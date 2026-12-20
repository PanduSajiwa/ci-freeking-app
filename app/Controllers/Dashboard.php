<?php
namespace App\Controllers;

use App\Models\ParkingSubmissionModel;
use App\Models\ParkingQuotaModel;
use App\Models\CustomerModel;
use App\Models\VehicleModel;

class Dashboard extends BaseController
{
    public function index()
    {
        $userRole = session()->get('role');
        $userId = session()->get('user_id');

        // Karyawan has no dashboard; send them straight to their submissions.
        if ($userRole === 'employee') {
            return redirect()->to('/parkingsubmissions');
        }

        $submissionModel = new ParkingSubmissionModel();
        $quotaModel = new ParkingQuotaModel();
        $customerModel = new CustomerModel();
        $vehicleModel = new VehicleModel();
        
        // Base stats
        $data = [
            'title' => 'Dashboard',
            'totalSubmissions' => $submissionModel->countAll(),
            'pendingSubmissions' => $submissionModel->where('status', 'submitted')->countAllResults(),
            'approvedSubmissions' => $submissionModel->where('status', 'approved')->countAllResults(),
            'currentMonthQuota' => $quotaModel->getCurrentMonthQuota(),
            'totalCustomers' => $customerModel->countAll(),
            'totalVehicles' => $vehicleModel->countAll()
        ];
        
        // Role-specific stats
        if ($userRole === 'operation_manager') {
            $data['pendingApprovals'] = $submissionModel->getPendingApprovalCount('operation_manager');
            // "Disetujui" = pengajuan yang sudah disetujui manager ini (bukan status final)
            $data['approvedSubmissions'] = $submissionModel->where('operation_manager_id', $userId)
                                                          ->where('operation_manager_approval', 'approved')
                                                          ->countAllResults();
        } elseif ($userRole === 'admin') {
            $data['pendingApprovals'] = $submissionModel->getPendingApprovalCount('admin');
            // Admin "Disetujui" = pengajuan yang final approved
            $data['approvedSubmissions'] = $submissionModel->where('status', 'approved')->countAllResults();
        } elseif ($userRole === 'employee') {
            $data['mySubmissions'] = $submissionModel->where('submitted_by', $userId)->countAllResults();
            $data['myPendingSubmissions'] = $submissionModel->where('submitted_by', $userId)
                                                           ->where('status', 'submitted')
                                                           ->countAllResults();
            // Employee "Disetujui" = pengajuan sendiri yang sudah approved
            $data['approvedSubmissions'] = $submissionModel->where('submitted_by', $userId)
                                                          ->where('status', 'approved')
                                                          ->countAllResults();
            // Employee only sees own submissions count
            $data['totalSubmissions'] = $data['mySubmissions'];
            $data['pendingSubmissions'] = $data['myPendingSubmissions'];
        }
        
        // Recent submissions
        $data['recentSubmissions'] = $submissionModel->select('parking_submissions.*, customers.full_name, vehicles.license_plate')
                                                    ->join('customers', 'customers.id = parking_submissions.customer_id')
                                                    ->join('vehicles', 'vehicles.id = parking_submissions.vehicle_id')
                                                    ->orderBy('parking_submissions.created_at', 'DESC')
                                                    ->limit(5)
                                                    ->get()
                                                    ->getResultArray();
        
        return view('dashboard/index', $data);
    }
}