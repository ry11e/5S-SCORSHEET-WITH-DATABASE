<?php

namespace App\Models;

use CodeIgniter\Model;

class AuditSessionModel extends Model
{
    protected $table = 'audit_sessions';
    protected $primaryKey = 'id';
    protected $returnType = 'array';
    protected $allowedFields = [
        'year', 'quarter', 'office_id', 'auditor_id', 'observer_id',
        'user_id', 'site_name', 'auditor_name', 'observer_name', 
        'audit_date',  'status', 'completed_at', 'created_at','updated_at', 'started_at', 'deleted_at'
    ];
    protected $useTimestamps = true;
    protected $createdField = 'created_at';
    protected $updatedField = 'updated_at';
    protected $useSoftDeletes = true;
    protected $deletedField = 'deleted_at';
}