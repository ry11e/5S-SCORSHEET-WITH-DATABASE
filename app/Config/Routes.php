<?php

namespace Config;

$routes = Services::routes();

$routes->setDefaultNamespace('App\Controllers');
$routes->setDefaultController('Auth');
$routes->setDefaultMethod('login');

// Auth Routes
$routes->get('/', 'Auth::login');
$routes->get('/login', 'Auth::login');
$routes->post('/login', 'Auth::attemptLogin');
$routes->get('/logout', 'Auth::logout');

// Audit Route
$routes->get('/audit', 'Audit::index');
$routes->get('/audit/actionPlan', 'Audit::actionPlan');

// Admin Route
$routes->get('/adminDashboard', 'AdminController::index');
$routes->get('/api/admin/loadSessions','AdminController::loadSessions');
$routes->post('/api/admin/addSession', 'AdminController::addSession');

// API Routes for database sync
$routes->post('/api/audit/saveScores', 'Audit::saveScores');
$routes->get('/api/audit/loadScores', 'Audit::loadScores');
$routes->post('/api/audit/saveQuarterAuditors', 'Audit::saveQuarterAuditors');
$routes->post('/api/audit/saveRemarks', 'Audit::saveRemarks');
$routes->post('/api/audit/saveActionPlan', 'Audit::saveActionPlan');
$routes->get('/api/audit/loadActionPlan', 'Audit::loadActionPlan');

// Photo routes - add these at the bottom
$routes->post('/api/audit/uploadPhoto', 'Audit::uploadPhoto');
$routes->get('/api/audit/getPhotos', 'Audit::getPhotos');
$routes->post('/api/audit/deletePhoto', 'Audit::deletePhoto');
$routes->post('/api/audit/savePhotos', 'Audit::savePhotos');
$routes->get('images/getPhotoDirectory/(:num)/(:any)', 'Audit::getPhotoDirectory/$1/$2');

// Action Plan routes
$routes->post('/api/audit/saveActionPlan', 'Audit::saveActionPlan');
$routes->get('/api/audit/loadActionPlan', 'Audit::loadActionPlan');
$routes->post('/api/audit/clearSessionData', 'Audit::clearSessionData');

// Profile API Routes
$routes->get('/api/auth/checkLogin', 'Auth::checkLogin');
$routes->get('/api/auth/getProfile', 'Auth::getProfile');
$routes->post('/api/auth/changePassword', 'Auth::changePassword');
$routes->post('/api/auth/updateProfile', 'Auth::updateProfile');