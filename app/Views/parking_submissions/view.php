<?= $this->include('templates/header') ?>
<?= $this->include('templates/sidebar') ?>

<div class="content-wrapper">
    <section class="content-header">
        <div class="container-fluid">
            <div class="row mb-2">
                <div class="col-sm-6">
                    <h1>Detail Pengajuan</h1>
                </div>
                <div class="col-sm-6">
                    <ol class="breadcrumb float-sm-right">
                        <li class="breadcrumb-item"><a href="<?= base_url('/dashboard') ?>">Dashboard</a></li>
                        <li class="breadcrumb-item"><a href="<?= base_url('/parkingsubmissions') ?>">Pengajuan</a></li>
                        <li class="breadcrumb-item active">Detail</li>
                    </ol>
                </div>
            </div>
        </div>
    </section>

    <section class="content">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-6">
                    <div class="card card-primary">
                        <div class="card-header">
                            <h3 class="card-title">Informasi Pengajuan</h3>
                        </div>
                        <div class="card-body">
                            <table class="table table-bordered">
                                <tr>
                                    <th width="40%">Kode Pengajuan</th>
                                    <td><?= $submission['submission_code'] ?></td>
                                </tr>
                                <tr>
                                    <th>Tanggal Pengajuan</th>
                                    <td><?= date('d/m/Y', strtotime($submission['submission_date'])) ?></td>
                                </tr>
                                <tr>
                                    <th>Durasi</th>
                                    <td><?= $submission['duration_days'] ?> hari</td>
                                </tr>
                                <tr>
                                    <th>Tujuan</th>
                                    <td><?= $submission['purpose'] ?></td>
                                </tr>
                                <tr>
                                    <th>Status</th>
                                    <td>
                                        <span class="badge badge-<?= getStatusBadge($submission['status']) ?>">
                                            <?= strtoupper($submission['status']) ?>
                                        </span>
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </div>

                    <div class="card card-info">
                        <div class="card-header">
                            <h3 class="card-title">Informasi Karyawan</h3>
                        </div>
                        <div class="card-body">
                            <table class="table table-bordered">
                                <tr>
                                    <th width="40%">NIK</th>
                                    <td><?= $submission['nik'] ?></td>
                                </tr>
                                <tr>
                                    <th>Nama Lengkap</th>
                                    <td><?= $submission['employee_name'] ?></td>
                                </tr>
                                <tr>
                                    <th>Perusahaan</th>
                                    <td><?= $submission['company'] ?></td>
                                </tr>
                                <tr>
                                    <th>Telepon</th>
                                    <td><?= $submission['phone'] ?></td>
                                </tr>
                                <tr>
                                    <th>Email</th>
                                    <td><?= $submission['email'] ?></td>
                                </tr>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="card card-success">
                        <div class="card-header">
                            <h3 class="card-title">Informasi Kendaraan</h3>
                        </div>
                        <div class="card-body">
                            <table class="table table-bordered">
                                <tr>
                                    <th width="40%">Plat Nomor</th>
                                    <td><?= $submission['license_plate'] ?></td>
                                </tr>
                                <tr>
                                    <th>Tipe Kendaraan</th>
                                    <td><?= strtoupper($submission['vehicle_type']) ?></td>
                                </tr>
                                <tr>
                                    <th>Merk</th>
                                    <td><?= $submission['brand'] ?></td>
                                </tr>
                                <tr>
                                    <th>Model</th>
                                    <td><?= $submission['model'] ?></td>
                                </tr>
                                <tr>
                                    <th>Warna</th>
                                    <td><?= $submission['color'] ?></td>
                                </tr>
                            </table>
                        </div>
                    </div>

                    <div class="card card-warning">
                        <div class="card-header">
                            <h3 class="card-title"><i class="fas fa-folder-open"></i> Berkas</h3>
                        </div>
                        <div class="card-body">
                            <?php
                                $berkas = [
                                    ['field' => 'id_card_image',        'label' => 'KTP',                'icon' => 'fa-id-card'],
                                    ['field' => 'vehicle_image',        'label' => 'Foto Kendaraan',     'icon' => 'fa-car-side'],
                                    ['field' => 'supporting_doc_image', 'label' => 'Dokumen Pendukung',  'icon' => 'fa-file-contract'],
                                ];
                                $hasAny = false;
                                foreach ($berkas as $b) { if (!empty($submission[$b['field']])) { $hasAny = true; break; } }
                            ?>
                            <?php if ($hasAny): ?>
                            <div class="row">
                                <?php foreach ($berkas as $b):
                                    if (empty($submission[$b['field']])) continue;
                                    $file = $submission[$b['field']];
                                    $url = base_url('/uploads/' . $file);
                                    $ext = strtolower(pathinfo($file, PATHINFO_EXTENSION));
                                    $isImage = in_array($ext, ['jpg','jpeg','png','gif','webp']);
                                ?>
                                <div class="col-md-4 text-center mb-3">
                                    <p><i class="fas <?= $b['icon'] ?>"></i> <strong><?= $b['label'] ?></strong></p>
                                    <a href="<?= $url ?>" target="_blank">
                                        <?php if ($isImage): ?>
                                            <img src="<?= $url ?>" class="img-fluid img-thumbnail" style="max-height: 120px;" alt="<?= $b['label'] ?>">
                                        <?php else: ?>
                                            <div class="p-3 border rounded" style="background:#f8f9fa;">
                                                <i class="fas fa-file-<?= $ext === 'pdf' ? 'pdf' : 'alt' ?> fa-3x text-<?= $ext === 'pdf' ? 'danger' : 'secondary' ?>"></i>
                                                <div class="small mt-2"><?= strtoupper($ext ?: 'FILE') ?></div>
                                            </div>
                                        <?php endif; ?>
                                    </a>
                                    <div class="mt-1"><small><a href="<?= $url ?>" target="_blank"><i class="fas fa-external-link-alt"></i> Buka</a></small></div>
                                </div>
                                <?php endforeach; ?>
                            </div>
                            <?php else: ?>
                                <p class="text-muted text-center my-3"><i class="fas fa-folder-minus fa-2x d-block mb-2"></i>Tidak ada berkas yang dilampirkan.</p>
                            <?php endif; ?>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Approval History -->
            <div class="card card-default">
                <div class="card-header">
                    <h3 class="card-title">Riwayat Approval</h3>
                </div>
                <div class="card-body">
                    <div class="row">
                        <?php
                            $badgeFor = function ($status) {
                                return [
                                    'approved' => 'success',
                                    'rejected' => 'danger',
                                    'terminated' => 'dark',
                                    'pending' => 'warning',
                                ][$status] ?? 'secondary';
                            };
                            $hasActed = function ($status, $date) {
                                return in_array($status, ['approved', 'rejected', 'terminated'], true) && !empty($date);
                            };
                            $mgrActed = $hasActed($submission['operation_manager_approval'] ?? null, $submission['operation_manager_approval_date'] ?? null);
                            $deptActed = $hasActed($submission['parking_dept_approval'] ?? null, $submission['parking_dept_approval_date'] ?? null);
                        ?>
                        <div class="col-md-6">
                            <h5>Operation Manager</h5>
                            <?php if ($mgrActed): ?>
                            <p>
                                Status: <span class="badge badge-<?= $badgeFor($submission['operation_manager_approval']) ?>">
                                    <?= strtoupper($submission['operation_manager_approval']) ?>
                                </span><br>
                                Tanggal: <?= date('d/m/Y H:i', strtotime($submission['operation_manager_approval_date'])) ?><br>
                                Catatan: <?= $submission['operation_manager_notes'] ?: '-' ?>
                            </p>
                            <?php else: ?>
                            <p>
                                Status: <span class="badge badge-warning">PENDING</span><br>
                                <span class="text-muted">Menunggu approval</span>
                            </p>
                            <?php endif; ?>
                        </div>

                        <div class="col-md-6">
                            <h5>Parking Department</h5>
                            <?php if ($deptActed): ?>
                                <p>
                                Status: <span class="badge badge-<?= $badgeFor($submission['parking_dept_approval']) ?>">
                                    <?= strtoupper($submission['parking_dept_approval']) ?>
                                </span><br>
                                Kuota Diberikan: <?= !empty($submission['quota_given']) ? $submission['quota_given'] . ' slot' : 'Tidak' ?><br>
                                Tanggal: <?= date('d/m/Y H:i', strtotime($submission['parking_dept_approval_date'])) ?><br>
                                Catatan: <?= $submission['parking_dept_notes'] ?: '-' ?>
                            </p>
                            <?php else: ?>
                            <p>
                                Status: <span class="badge badge-warning">PENDING</span><br>
                                <span class="text-muted">Menunggu approval</span>
                            </p>
                            <?php endif; ?>
                        </div>
                    </div>

                    <?php
                        $role = session()->get('role');
                        $mgrStatus = $submission['operation_manager_approval'] ?? null;
                        $deptStatus = $submission['parking_dept_approval'] ?? null;
                        $overall = $submission['status'] ?? null;
                        $locked = in_array($overall, ['rejected', 'approved', 'terminated', 'expired'], true);

                        // A side is "pending" if it is null, empty, or literally 'pending'
                        $mgrPending = in_array($mgrStatus, [null, '', 'pending'], true);
                        $deptPending = in_array($deptStatus, [null, '', 'pending'], true);

                        $managerCanAct = $role === 'operation_manager' && $mgrPending && !$locked;
                        $adminCanAct = $role === 'admin' && $mgrStatus === 'approved' && $deptPending && !$locked;
                    ?>

                    <?php if ($managerCanAct || $adminCanAct): ?>
                    <div class="row mt-3" id="approve-form">
                        <div class="col-12">
                            <hr>
                            <h5 class="mb-3"><i class="fas fa-gavel"></i> Tindakan Approval (<?= $managerCanAct ? 'Operation Manager' : 'Parking Department' ?>)</h5>

                            <?php if ($adminCanAct): ?>
                                <button type="button" class="btn btn-success" data-toggle="modal" data-target="#approveQuotaModal">
                                    <i class="fas fa-check"></i> Setujui + Beri Kuota
                                </button>
                            <?php else: ?>
                                <a href="<?= base_url('/parkingsubmissions/approve/' . $submission['id']) ?>" class="btn btn-success" onclick="return confirm('Setujui pengajuan ini?');">
                                    <i class="fas fa-check"></i> Setujui
                                </a>
                            <?php endif; ?>

                            <button type="button" class="btn btn-danger" data-toggle="modal" data-target="#rejectModal" id="reject-form">
                                <i class="fas fa-times"></i> Tolak Pengajuan
                            </button>
                        </div>
                    </div>

                    <!-- Reject Modal -->
                    <div class="modal fade" id="rejectModal">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h4 class="modal-title">Tolak Pengajuan</h4>
                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                </div>
                                <form action="<?= base_url('/parkingsubmissions/reject/' . $submission['id']) ?>" method="post">
                                    <?= csrf_field() ?>
                                    <div class="modal-body">
                                        <div class="form-group">
                                            <label>Alasan Penolakan</label>
                                            <textarea name="notes" class="form-control" rows="4" placeholder="Jelaskan alasan penolakan..." required></textarea>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <button type="submit" class="btn btn-danger">Tolak</button>
                                        <button type="button" class="btn btn-default" data-dismiss="modal">Batal</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>

                    <?php if ($adminCanAct): ?>
                    <!-- Approve with Quota Modal -->
                    <div class="modal fade" id="approveQuotaModal">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h4 class="modal-title">Setujui + Beri Kuota</h4>
                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                </div>
                                <form action="<?= base_url('/parkingsubmissions/approve/' . $submission['id']) ?>" method="post">
                                    <?= csrf_field() ?>
                                    <div class="modal-body">
                                        <div class="form-group">
                                            <label>Jumlah Kuota Diberikan</label>
                                            <input type="number" name="quota_given" class="form-control" min="1" value="1" required>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <button type="submit" class="btn btn-success">Setujui</button>
                                        <button type="button" class="btn btn-default" data-dismiss="modal">Batal</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                    <?php endif; ?>
                    <?php endif; ?>

                    <!-- Terminate button: admin only, and only after Operation Manager has approved -->
                    <div class="row mt-3">
                        <div class="col-12">
                            <?php if ($role === 'admin' && $mgrStatus === 'approved' && !$locked): ?>
                                <button type="button" class="btn btn-outline-danger" data-toggle="modal" data-target="#terminateModal">
                                    <i class="fas fa-ban"></i> Hentikan / Putus Pengajuan
                                </button>
                            <?php endif; ?>
                        </div>
                    </div>

                    <!-- Terminate Modal -->
                    <div class="modal fade" id="terminateModal">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h4 class="modal-title">Hentikan Pengajuan</h4>
                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                </div>
                                <form action="<?= base_url('/parkingsubmissions/terminate/' . $submission['id']) ?>" method="post">
                                    <?= csrf_field() ?>
                                    <div class="modal-body">
                                        <div class="form-group">
                                            <label>Alasan Penghentian</label>
                                            <textarea name="termination_reason" class="form-control" rows="4" placeholder="Jelaskan alasan penghentian..." required></textarea>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <button type="submit" class="btn btn-danger">Hentikan Pengajuan</button>
                                        <button type="button" class="btn btn-default" data-dismiss="modal">Batal</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</div>

<?= $this->include('templates/footer') ?>

<?php // Using helper function getStatusBadge() from app/Helpers/auth_helper.php ?>