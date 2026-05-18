<?php

namespace App\Models;

use CodeIgniter\Model;

class AuditPhotoModel extends Model
{
    protected $table = 'audit_photos';
    protected $primaryKey = 'id';
    protected $returnType = 'array';
    protected $allowedFields = [
        'audit_session_id', 'quarter', 'question_id', 'file_name', 'file_path', 'file_size', 'uploaded_at', 'updated_at', 'deleted_at'
    ];

    
    protected $useTimestamps = true;
    protected $createdField = 'uploaded_at';
    protected $useSoftDeletes = true;
    protected $deletedField   = 'deleted_at';
    protected $updatedField = 'updated_at';
}