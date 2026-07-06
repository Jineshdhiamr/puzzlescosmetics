<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class PaymentWithPaypal extends Model
{
    use Auditable;
    protected $table = 'payment_with_paypal';
    protected $fillable =[
        "payment_id", "transaction_id"
    ];
}
