<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class GeneralSetting extends Model
{
    use Auditable;
    protected $fillable =[

        "site_title", "site_logo", "site_video", "is_rtl", "currency", "currency_position", "staff_access", "date_format", "theme", "developed_by", "invoice_format", "state", "gst_number"
    ];
}
