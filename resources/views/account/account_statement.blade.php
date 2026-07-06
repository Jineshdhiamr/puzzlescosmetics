@extends('layout.main') @section('content')
    @if(session()->has('message'))
        <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{!! session()->get('message') !!}</div>
    @endif
    <section class="forms">
        <div class="container-fluid">
            <h3>Account Statement</h3>
            <strong>Account:</strong> {{$lims_account_data->name}} [{{$lims_account_data->account_no}}]
        </div>
        <div class="table-responsive mb-4">
            <table id="account-table" class="table table-hover">
                <thead>
                    <tr>
                        <th class="not-exported"></th>
                        <th>date</th>
                        <th>Type</th>
                    <th>Description</th>
                        <th>Payment Reference</th>
                        <th>Transaction Reference</th>
                        <th>Credit</th>
                        <th>Debit</th>
                        <th>Balance</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach($credit_list as $key => $credit)
                                    <?php
                        $transaction = App\Sale::find($credit->sale_id);
                        $balance = $balance + $credit->amount;
                                    ?>
                                    <tr>
                                        <td>{{$key}}</td>
                                        <td>{{date($general_setting->date_format, strtotime($credit->created_at->toDateString()))}}</td>
                                        <td>Sale</td>
                                        <td>@if($transaction && $transaction->customer){{$transaction->customer->name}}@endif</td>
                                        <td>{{$credit->payment_reference}}</td>
                                        @if($transaction)
                                            <td>{{$transaction->reference_no}}</td>
                                        @else
                                            <td></td>
                                        @endif
                                        <td>{{number_format((float) $credit->amount, 0, '.', '')}}</td>
                                        <td>0.00</td>
                                        <td>{{number_format((float) $balance, 0, '.', '')}}</td>
                                    </tr>
                    @endforeach

                    @foreach($recieved_money_transfer_list as $key => $recieved_money)
                                    <?php
                        $balance = $balance + $recieved_money->amount;
                                    ?>
                                    <tr>
                                        <td>{{$key}}</td>
                                        <td>{{date($general_setting->date_format, strtotime($recieved_money->created_at->toDateString()))}}
                                        </td>
                                        <td>Transfer</td>
                                        <td>{{$recieved_money->toAccount->name}}</td>
                                        <td>{{$recieved_money->reference_no}}</td>
                                        <td></td>
                                        <td>{{number_format((float) $recieved_money->amount, 0, '.', '')}}</td>
                                        <td>0.00</td>
                                        <td>{{number_format((float) $balance, 0, '.', '')}}</td>
                                    </tr>
                    @endforeach

                    @foreach($debit_list as $key => $debit)
                                    <?php
                        $transaction = App\Purchase::find($debit->purchase_id);
                        $balance = $balance - $debit->amount;
                                    ?>
                                    <tr>
                                        <td>{{$key}}</td>
                                        <td>{{date($general_setting->date_format, strtotime($debit->created_at->toDateString()))}}</td>
                                        <td>Purchase</td>
                                        <td>@if($transaction && $transaction->supplier){{$transaction->supplier->name}}@endif</td>
                                        <td>{{$debit->payment_reference}}</td>
                                        @if($transaction)
                                            <td>{{$transaction->reference_no}}</td>
                                        @else
                                            <td></td>
                                        @endif
                                        <td>0.00</td>
                                        <td>{{number_format((float) $debit->amount, 0, '.', '')}}</td>
                                        <td>{{number_format((float) $balance, 0, '.', '')}}</td>
                                    </tr>
                    @endforeach

                    @foreach($return_list as $key => $return)
                                    <?php
                        $transaction = App\Returns::find($return->return_id);
                        $balance = $balance - $return->grand_total;
                                    ?>
                                    <tr>
                                        <td>{{$key}}</td>
                                        <td>{{date($general_setting->date_format, strtotime($return->created_at->toDateString()))}}</td>
                                        <td>Return</td>
                                        <td>@if($transaction && $transaction->customer){{$transaction->customer->name}}@endif</td>
                                        <td>{{$return->reference_no}}</td>
                                        @if($transaction)
                                            <td>{{$transaction->reference_no}}</td>
                                        @else
                                            <td></td>
                                        @endif
                                        <td>0.00</td>
                                        <td>{{number_format((float) $return->grand_total, 0, '.', '')}}</td>
                                        <td>{{number_format((float) $balance, 0, '.', '')}}</td>
                                    </tr>
                    @endforeach

                    @foreach($purchase_return_list as $key => $return)
                                    <?php
                        $transaction = App\ReturnPurchase::find($return->return_id);
                        $balance = $balance + $return->grand_total;
                                    ?>
                                    <tr>
                                        <td>{{$key}}</td>
                                        <td>{{date($general_setting->date_format, strtotime($return->created_at->toDateString()))}}</td>
                                        <td>Purchase Return</td>
                                        <td>@if($transaction && $transaction->supplier){{$transaction->supplier->name}}@endif</td>
                                        <td>{{$return->reference_no}}</td>
                                        @if($transaction)
                                            <td>{{$transaction->reference_no}}</td>
                                        @else
                                            <td></td>
                                        @endif
                                        <td>{{number_format((float) $return->grand_total, 0, '.', '')}}</td>
                                        <td>0.00</td>
                                        <td>{{number_format((float) $balance, 0, '.', '')}}</td>
                                    </tr>
                    @endforeach

                    @foreach($expense_list as $key => $expense)
                        @php $balance = $balance - $expense->amount; @endphp
                        <tr>
                            <td>{{$key}}</td>
                            <td>{{date($general_setting->date_format, strtotime($expense->created_at->toDateString()))}}</td>
                            <td>Expense</td>
                            <td>{{$expense->note}}</td>
                            <td>{{$expense->reference_no}}</td>
                            <td></td>
                            <td>0.00</td>
                            <td>{{number_format((float) $expense->amount, 0, '.', '')}}</td>
                            <td>{{number_format((float) $balance, 0, '.', '')}}</td>
                        </tr>
                    @endforeach

                    @foreach($payroll_list as $key => $payroll)
                        @php $balance = $balance - $payroll->amount; @endphp
                        <tr>
                            <td>{{$key}}</td>
                            <td>{{date($general_setting->date_format, strtotime($payroll->created_at->toDateString()))}}</td>
                            <td>Payroll</td>
                            <td>@if($payroll->employee){{$payroll->employee->name}}@endif</td>
                            <td>{{$payroll->reference_no}}</td>
                            <td></td>
                            <td>0.00</td>
                            <td>{{number_format((float) $payroll->amount, 0, '.', '')}}</td>
                            <td>{{number_format((float) $balance, 0, '.', '')}}</td>
                        </tr>
                    @endforeach

                    @foreach($sent_money_transfer_list as $key => $sent_money)
                        @php $balance = $balance - $sent_money->amount; @endphp
                        <tr>
                            <td>{{$key}}</td>
                            <td>{{date($general_setting->date_format, strtotime($sent_money->created_at->toDateString()))}}</td>
                            <td>Transfer</td>
                            <td>{{$sent_money->toAccount->name}}</td>
                            <td>{{$sent_money->reference_no}}</td>
                            <td></td>
                            <td>0.00</td>
                            <td>{{number_format((float) $sent_money->amount, 0, '.', '')}}</td>
                            <td>{{number_format((float) $balance, 0, '.', '')}}</td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    </section>


@endsection
@push('scripts')
    <script type="text/javascript">
        $("ul#account").siblings('a').attr('aria-expanded', 'true');
        $("ul#account").addClass("show");
        $("ul#account #account-statement-menu").addClass("active");

        var table = $('#account-table').DataTable({
            "order": [],
            'language': {
                'lengthMenu': '_MENU_ records per page',
                "info": '<small>Showing _START_ - _END_ (_TOTAL_)</small>',
                "search": 'Search',
                'paginate': {
                    'previous': '<i class="dripicons-chevron-left"></i>',
                    'next': '<i class="dripicons-chevron-right"></i>'
                }
            },
            'columnDefs': [
                {
                    "orderable": false,
                    'targets': 0
                },
                {
                    'render': function (data, type, row, meta) {
                        if (type === 'display') {
                            data = '<div class="checkbox"><input type="checkbox" class="dt-checkboxes"><label></label></div>';
                        }

                        return data;
                    },
                    'checkboxes': {
                        'selectRow': true,
                        'selectAllRender': '<div class="checkbox"><input type="checkbox" class="dt-checkboxes"><label></label></div>'
                    },
                    'targets': [0]
                }
            ],
            'select': { style: 'multi', selector: 'td:first-child' },
            'lengthMenu': [[10, 25, 50, -1], [10, 25, 50, "All"]],
            dom: '<"row"lfB>rtip',
            buttons: [
                {
                    extend: 'pdf',
                    text: '<i title="export to pdf" class="fa fa-file-pdf-o"></i>',
                    exportOptions: {
                        columns: ':visible:Not(.not-exported)',
                        rows: ':visible'
                    }
                },
                {
                    extend: 'csv',
                    text: '<i title="export to csv" class="fa fa-file-text-o"></i>',
                    exportOptions: {
                        columns: ':visible:Not(.not-exported)',
                        rows: ':visible'
                    }
                },
                {
                    extend: 'print',
                    text: '<i title="print" class="fa fa-print"></i>',
                    exportOptions: {
                        columns: ':visible:Not(.not-exported)',
                        rows: ':visible'
                    }
                },
                {
                    extend: 'colvis',
                    text: '<i title="column visibility" class="fa fa-eye"></i>',
                    columns: ':gt(0)'
                },
            ],
        });

    </script>
@endpush