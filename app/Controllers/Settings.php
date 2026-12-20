<?php
namespace App\Controllers;

use App\Models\SettingModel;
use App\Helpers\PermissionHelper;

class Settings extends BaseController
{
    protected $settingModel;

    public function __construct()
    {
        $this->settingModel = new SettingModel();
    }

    public function index()
    {
        if (!PermissionHelper::hasRole(['admin', 'parking_dept'])) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound();
        }

        if (strtolower($this->request->getMethod()) === 'post') {
            $quota = (int) $this->request->getPost('employee_monthly_quota');
            if ($quota < 1 || $quota > 100) {
                return redirect()->back()->with('error', 'Kuota harus antara 1 dan 100.');
            }
            $this->settingModel->setValue('employee_monthly_quota', $quota);
            return redirect()->to('/settings')->with('success', 'Kuota per karyawan berhasil diperbarui menjadi ' . $quota . ' per bulan.');
        }

        return view('settings/index', [
            'title' => 'Pengaturan Sistem',
            'employeeMonthlyQuota' => $this->settingModel->getEmployeeMonthlyQuota(),
        ]);
    }
}
