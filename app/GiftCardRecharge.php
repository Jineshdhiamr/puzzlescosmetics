<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class GiftCardRecharge extends Model
{
    use Auditable;
    protected $table = 'gift_card_recharges';

    protected $fillable =[

        "gift_card_id", "amount", "user_id"
    ];
}
