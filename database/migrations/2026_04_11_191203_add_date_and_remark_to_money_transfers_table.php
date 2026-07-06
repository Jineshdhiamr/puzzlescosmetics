<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddDateAndRemarkToMoneyTransfersTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('money_transfers', function (Blueprint $table) {
            $table->date('transfer_date')->nullable()->after('reference_no');
            $table->text('remark')->nullable()->after('amount');
        });

        // Set transfer_date for existing records to their creation date
        DB::table('money_transfers')->whereNull('transfer_date')->update([
            'transfer_date' => DB::raw('DATE(created_at)')
        ]);
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('money_transfers', function (Blueprint $table) {
            $table->dropColumn(['transfer_date', 'remark']);
        });
    }
}
