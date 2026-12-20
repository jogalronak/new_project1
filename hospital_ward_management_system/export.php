<?php
require_once __DIR__.'/config/config.php';require_once __DIR__.'/includes/functions.php';require_role(['admin']);
$from=$_GET['from']??date('Y-m-01');$to=$_GET['to']??date('Y-m-d');if(!valid_date($from)||!valid_date($to)||$from>$to){http_response_code(400);exit('Invalid date range');}
header('Content-Type: text/csv; charset=utf-8');header('Content-Disposition: attachment; filename="hospital-report-'.$from.'-to-'.$to.'.csv"');
$out=fopen('php://output','w');fputcsv($out,['Bill ID','Patient','Admission Date','Discharge Date','Nights','Rate Per Night','Total Amount','Generated At']);
$s=$pdo->prepare("SELECT bi.id,p.full_name,a.admission_date,a.discharge_date,bi.nights,bi.rate_per_night,bi.total_amount,bi.generated_at FROM A_bills bi JOIN A_admissions a ON a.id=bi.admission_id JOIN A_patients p ON p.id=a.patient_id WHERE DATE(bi.generated_at) BETWEEN ? AND ? ORDER BY bi.generated_at DESC");$s->execute([$from,$to]);while($r=$s->fetch())fputcsv($out,$r);fclose($out);exit;
