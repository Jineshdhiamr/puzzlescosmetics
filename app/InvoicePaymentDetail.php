<?php

namespace App;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class InvoicePaymentDetail extends Model
{
    use Auditable;
    use HasFactory;
}
