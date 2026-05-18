<?php

namespace App\Models;

use CodeIgniter\Model;

class ActionPlanItemModel extends Model
{
    protected $table = 'action_plan_items';
    protected $primaryKey = 'id';
    
    protected $returnType = 'array';
    protected $allowedFields = [
        'audit_session_id', 'quarter', 'ref_criteria', 'description', 
        'findings', 'target_date', 'status', 'for_action', 'created_at', 'updated_at', 'deleted_at'
    ];
    protected $useTimestamps = true;
    protected $createdField = 'created_at';
    protected $updatedField = 'updated_at';
    protected $useSoftDeletes = true;
    protected $deletedField = 'deleted_at';
}