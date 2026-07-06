@extends('layout.main') @section('content')
@if(session()->has('message'))
  <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{!! session()->get('message') !!}</div>
@endif
@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif

<section>
    <div class="container-fluid">
        <div class="card" style="border-radius: 24px; box-shadow: 0 10px 40px rgba(0,0,0,0.04); overflow: hidden; border: none; padding: 20px;">
            <div class="d-flex align-items-center mb-4">
                <button class="btn btn-info" data-toggle="modal" data-target="#createModal" style="border-radius: 12px; font-weight: 700; transform: translateY(-2px);"><i class="dripicons-plus"></i> Add Attendance </button>
            </div>
            <div class="table-responsive">
                <table id="attendance-table" class="table table-modern">
                    <thead>
                        <tr>
                            <th class="not-exported"></th>
                            <th style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">date</th>
                            <th style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Employee</th>
                            <th style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">CheckIn</th>
                            <th style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">CheckOut</th>
                            <th style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Status</th>
                            <th style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Created By</th>
                            <th class="not-exported" style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">action</th>
                        </tr>
                    </thead>
            <tbody>
                @foreach($lims_attendance_all as $key=>$attendance)
                @php
                    $employee = \App\Employee::find($attendance->employee_id);
                    $user = \App\User::find($attendance->user_id);
                @endphp
                <tr data-id="{{$attendance->id}}">
                    <td>{{$key}}</td>
                    <td>{{ date($general_setting->date_format, strtotime($attendance->date)) }}</td>
                    <td>{{ $employee->name }}</td>
                    <td>{{ $attendance->checkin }}</td>
                    <td>{{ $attendance->checkout }}</td>
                    @if($attendance->status)
                        <td><div class="badge badge-success">Present</div></td>
                    @else()
                        <td><div class="badge badge-danger">Late</div></td>
                    @endif
                    <td>{{$user->name}}</td>
                    <td>
                        <div class="btn-group">
                            {{ Form::open(['route' => ['attendance.destroy', $attendance->id], 'method' => 'DELETE'] ) }}
                            <button type="submit" class="btn btn-sm btn-danger" onclick="return confirmDelete()" title="delete"><i class="dripicons-trash"></i></button>
                            {{ Form::close() }}
                        </div>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>
            </div>
        </div>
    </div>
</section>

<div id="createModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
    <div role="document" class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header d-flex align-items-center mb-4 pb-0" style="border-bottom: none;">
                <h5 id="exampleModalLabel" class="modal-title font-weight-bold" style="font-size: 1.25rem;"><i class="dripicons-plus text-indigo mr-2"></i>Add Attendance</h5>
                <button type="button" data-dismiss="modal" aria-label="Close" class="close text-muted" style="opacity: 1;"><span aria-hidden="true"><i class="dripicons-cross" style="font-size: 1.5rem;"></i></span></button>
            </div>
            <div class="modal-body px-4 pb-4">
              <p class="text-muted mb-4"><small><i class="fa fa-info-circle mr-1"></i> The field labels marked with * are required input fields.</small></p>
                {!! Form::open(['route' => 'attendance.store', 'method' => 'post', 'files' => true]) !!}
                <div class="row">
                    <div class="col-md-6 form-group">
                        <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Employee *</label>
                        <select class="form-control selectpicker" name="employee_id[]" required data-live-search="true" data-live-search-style="contains" title="Select Employee..." multiple data-style="btn-light">
                            @foreach($lims_employee_list as $employee)
                            <option value="{{$employee->id}}">{{$employee->name}}</option>
                            @endforeach
                        </select>
                    </div>
                    <div class="col-md-6 form-group">
                        <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">date *</label>
                        <input type="text" name="date" class="form-control date" value="{{date($general_setting->date_format)}}" required style="border-radius: 12px;">
                    </div>
                    <div class="col-md-6 form-group">
                        <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">CheckIn *</label>
                        <input type="text" id="checkin" name="checkin" class="form-control" value="{{$lims_hrm_setting_data->checkin}}" required style="border-radius: 12px;">
                    </div>
                    <div class="col-md-6 form-group">
                        <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">CheckOut *</label>
                        <input type="text" id="checkout" name="checkout" class="form-control" value="{{$lims_hrm_setting_data->checkout}}" required style="border-radius: 12px;">
                    </div>
                    <div class="col-md-12 form-group">
                        <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Note</label>
                        <textarea name="note" rows="3" class="form-control" style="border-radius: 12px;"></textarea>
                    </div>
                </div>
                <div class="form-group mt-3">
                    <button type="submit" class="btn btn-info w-100" style="border-radius: 12px; font-weight: 700; text-transform: uppercase;">submit</button>
                </div>
                {{ Form::close() }}
            </div>
        </div>
    </div>
</div>

@endsection

@push('scripts')
<script type="text/javascript">

	$("ul#hrm").siblings('a').attr('aria-expanded','true');
    $("ul#hrm").addClass("show");
    $("ul#hrm #attendance-menu").addClass("active");

    function confirmDelete() {
        if (confirm("Are you sure want to delete?")) {
            return true;
        }
        return false;
    }

    var attendance_id = [];
    var user_verified = <?php echo json_encode(env('USER_VERIFIED')) ?>;

    $.ajaxSetup({
        headers: {
            'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
        }
    });

	var date = $('.date');
    date.datepicker({
     format: "dd-mm-yyyy",
     autoclose: true,
     todayHighlight: true
     });

    $('#checkin, #checkout').timepicker({
    	'step': 15,
    });

    var table = $('#attendance-table').DataTable( {
        "order": [],
        'language': {
            'lengthMenu': '_MENU_ records per page',
             "info":      '<small>Showing _START_ - _END_ (_TOTAL_)</small>',
            "search":  'Search',
            'paginate': {
                    'previous': '<i class="dripicons-chevron-left"></i>',
                    'next': '<i class="dripicons-chevron-right"></i>'
            }
        },
        'columnDefs': [
            {
                "orderable": false,
                'targets': [0, 7]
            },
            {
                'render': function(data, type, row, meta){
                    if(type === 'display'){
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
        'select': { style: 'multi',  selector: 'td:first-child'},
        'lengthMenu': [[10, 25, 50, -1], [10, 25, 50, "All"]],
        dom: '<"row"lfB>rtip',
        buttons: [
            {
                extend: 'pdf',
                text: '<i title="export to pdf" class="fa fa-file-pdf-o"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible',
                }
            },
            {
                extend: 'csv',
                text: '<i title="export to csv" class="fa fa-file-text-o"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible',
                },
            },
            {
                extend: 'print',
                text: '<i title="print" class="fa fa-print"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible',
                },
            },
            {
                text: '<i title="delete" class="dripicons-cross"></i>',
                className: 'buttons-delete',
                action: function ( e, dt, node, config ) {
                    if(user_verified == '1') {
                        attendance_id.length = 0;
                        $(':checkbox:checked').each(function(i){
                            if(i){
                                attendance_id[i-1] = $(this).closest('tr').data('id');
                            }
                        });
                        if(attendance_id.length && confirm("Are you sure want to delete?")) {
                            $.ajax({
                                type:'POST',
                                url:'attendance/deletebyselection',
                                data:{
                                    attendanceIdArray: attendance_id
                                },
                                success:function(data){
                                    alert(data);
                                }
                            });
                            dt.rows({ page: 'current', selected: true }).remove().draw(false);
                        }
                        else if(!attendance_id.length)
                            alert('Nothing is selected!');
                    }
                    else
                        alert('This feature is disable for demo!');
                }
            },
            {
                extend: 'colvis',
                text: '<i title="column visibility" class="fa fa-eye"></i>',
                columns: ':gt(0)'
            },
        ],
    } );
</script>
@endpush
