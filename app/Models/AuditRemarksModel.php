<?php

namespace App\Models;

use CodeIgniter\Model;

class AuditRemarksModel extends Model
{
    protected $table = 'audit_remarks';
    protected $primaryKey = 'id';
    protected $returnType = 'array';
    protected $allowedFields = [
        'audit_session_id', 'remarks', 'signature', 'signature_date', 'created_at', 'updated_at', 'deleted_at'
    ];
    protected $useTimestamps = true;
    protected $createdField = 'created_at';
    protected $updatedField = 'updated_at';
    protected $useSoftDeletes = true;
    protected $deletedField = 'deleted_at';
}