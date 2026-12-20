<?= $this->include('templates/header') ?>
<?= $this->include('templates/sidebar') ?>

<div class="content-wrapper">
    <section class="content-header">
        <div class="container-fluid">
            <div class="row mb-2">
                <div class="col-sm-6">
                    <h1>Pengaturan Sistem</h1>
                </div>
                <div class="col-sm-6">
                    <ol class="breadcrumb float-sm-right">
                        <li class="breadcrumb-item"><a href="<?= base_url('/dashboard') ?>">Dashboard</a></li>
                        <li class="breadcrumb-item active">Pengaturan</li>
                    </ol>
                </div>
            </div>
        </div>
    </section>

    <section class="content">
        <div class="container-fluid">
            <?php if (session()->getFlashdata('success')): ?>
                <div class="alert alert-success"><?= session()->getFlashdata('success') ?></div>
            <?php endif; ?>
            <?php if (session()->getFlashdata('error')): ?>
                <div class="alert alert-danger"><?= session()->getFlashdata('error') ?></div>
            <?php endif; ?>

            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Kuota Pengajuan Karyawan</h3>
                </div>
                <form action="<?= base_url('/settings') ?>" method="post">
                    <?= csrf_field() ?>
                    <div class="card-body">
                        <div class="form-group">
                            <label for="employee_monthly_quota">
                                Jumlah maksimal pengajuan per karyawan / bulan
                            </label>
                            <input
                                type="number"
                                name="employee_monthly_quota"
                                id="employee_monthly_quota"
                                class="form-control"
                                min="1"
                                max="100"
                                value="<?= esc($employeeMonthlyQuota) ?>"
                                required
                            >
                            <small class="form-text text-muted">
                                Setiap karyawan hanya dapat mengajukan sebanyak nilai ini dalam satu bulan kalender. Nilai saat ini: <strong><?= esc($employeeMonthlyQuota) ?></strong>.
                            </small>
                        </div>
                    </div>
                    <div class="card-footer">
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save"></i> Simpan
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </section>
</div>

<?= $this->include('templates/footer') ?>
