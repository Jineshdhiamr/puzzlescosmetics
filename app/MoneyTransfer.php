<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class MoneyTransfer extends Model
{
    use Auditable;
    protected $fillable = ['reference_no', 'from_account_id', 'to_account_id', 'amount', 'transfer_date', 'remark'];

    public function fromAccount()
    {
    	return $this->belongsTo('App\Account');
    }

    public function toAccount()
    {
    	return $this->belongsTo('App\Account');
    }
}
