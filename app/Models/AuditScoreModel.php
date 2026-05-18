<?php

namespace App\Models;

use CodeIgniter\Model;

class AuditScoreModel extends Model
{
    protected $table = 'audit_scores';
    protected $primaryKey = 'id';
    protected $returnType = 'array';
    protected $allowedFields = [
        'audit_session_id', 'quarter', 'question_id', 'score', 'findings', 'comment', 'created_at', 'updated_at', 'deleted_at'
    ];
    protected $useTimestamps = true;
    protected $createdField = 'created_at';
    protected $updatedField = 'updated_at';
    protected $useSoftDeletes = true;
    protected $deletedField = 'deleted_at';
}