<?php

namespace App\Controllers;

use App\Controllers\BaseController;
use CodeIgniter\HTTP\ResponseInterface;

use App\Models\ActionPlanItemModel;
use App\Models\AuditPhotoModel;
use App\Models\AuditRemarksModel;
use App\Models\AuditScoreModel;
use App\Models\AuditSessionModel;
use App\Models\OfficesModel;
use App\Models\QuarterAuditorModel;
use App\Models\SessionAuditorModel;
use App\Models\SessionObserverModel;
use App\Models\UserModel;


class AdminController extends BaseController
{
    private $actionPlanModel;
    private $auditPhotoModel;
    private $auditRemarksModel;
    private $auditScoreModel;
    private $auditSessionModel;
    private $officesModel;
    private $quarterAuditorModel;
    private $sessionAuditorModel;
    private $sessionObserverModel;
    private $userModel;

    public function __construct(){
        $this->actionPlanModel = new ActionPlanItemModel();
        $this->auditPhotoModel = new AuditPhotoModel();
        $this->auditRemarksModel = new AuditRemarksModel();
        $this->auditScoreModel = new AuditScoreModel();
        $this->auditSessionModel = new AuditSessionModel();
        $this->officesModel = new OfficesModel();
        $this->quarterAuditorModel = new QuarterAuditorModel();
        $this->sessionAuditorModel = new SessionAuditorModel();
        $this->sessionObserverModel = new SessionObserverModel();
        $this->userModel = new UserModel();
    }

    public function index()
    {
        //
        if (!session()->get('logged_in')) {
            return redirect()->to('/login');
        }
        
        // Get or create active audit session
        /*
        $sessionId = $this->getOrCreateActiveSession();
        session()->set('active_session_id', $sessionId);
        
        // Load audit data from database
        $data = [
            'sessionId' => $sessionId
            //,'auditData' => $this->loadAuditData($sessionId)
        ];
        */

        //return view('audit_view', $data);
        return view('admin/admin_view');
        
    }


    public function loadSessions(){
        if(!$this->request->isAJAX()){
            return $this->response->setStatusCode(403);
        }

        $sessions = $this->auditSessionModel->findAll();



        return $this->response->setJSON(['sessions'  => $sessions]);
    }

    public function addSession(){
        if(!$this->request->isAJAX()){
            return $this->response->setStatusCode(403);
        }

        $json = $this->request->getJSON();

        $year = $json->year;
        $quarter = $json->quarter;
        $office = $json->office;
        $auditors = $json->auditors;

        $auditorString = implode(" | ", $auditors);

        $this->auditSessionModel->save([
            'year'=> $year,
            'quarter' => $quarter,
            'site_name' => $office,
            'auditor_name' => $auditorString
        ]);

        return $this->response->setJSON(['success' => true]);

    }

}


