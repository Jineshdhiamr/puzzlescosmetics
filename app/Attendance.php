<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Attendance extends Model
{
    use Auditable;
    protected $fillable =[
        "date", "employee_id", "user_id",
        "checkin", "checkout", "status", "note"
    ];
}
