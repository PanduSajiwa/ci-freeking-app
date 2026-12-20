<?php
namespace App\Models;

use CodeIgniter\Model;

class SettingModel extends Model
{
    protected $table = 'settings';
    protected $primaryKey = 'key';
    protected $returnType = 'array';
    protected $useAutoIncrement = false;
    protected $useTimestamps = false;
    protected $allowedFields = ['key', 'value'];

    public function getValue(string $key, $default = null)
    {
        $row = $this->find($key);
        return $row ? $row['value'] : $default;
    }

    public function setValue(string $key, $value): bool
    {
        $existing = $this->find($key);
        if ($existing) {
            return $this->update($key, ['value' => (string) $value]);
        }
        return (bool) $this->insert(['key' => $key, 'value' => (string) $value]);
    }

    public function getEmployeeMonthlyQuota(): int
    {
        return (int) $this->getValue('employee_monthly_quota', 3);
    }
}
