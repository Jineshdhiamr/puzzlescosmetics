@extends('layout.main') @section('content')

@if($errors->has('name'))
<div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ $errors->first('name') }}</div>
@endif
@if(session()->has('message'))
  <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('message') }}</div>
@endif
@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif

<section>
    <div class="container-fluid">
        <div class="card" style="border-radius: 24px; box-shadow: 0 10px 40px rgba(0,0,0,0.04); overflow: hidden; border: none; padding: 20px;">
            <div class="d-flex align-items-center mb-4">
                <button type="button" class="btn btn-info" data-toggle="modal" data-target="#createModal" style="border-radius: 12px; font-weight: 700; transform: translateY(-2px);"><i class="dripicons-plus"></i> Add Department</button>
            </div>
            <div class="table-responsive">
                <table id="department-table" class="table table-modern">
                    <thead>
                        <tr>
                            <th class="not-exported"></th>
                            <th style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Department</th>
                            <th class="not-exported" style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">action</th>
                        </tr>
                    </thead>
            <tbody>
                @foreach($lims_department_all as $key=>$department)
                <tr data-id="{{$department->id}}">
                    <td>{{$key}}</td>
                    <td>{{ $department->name }}</td>
                    <td>
                        <div class="btn-group">
                            <button type="button" class="btn btn-default btn-sm dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" style="border-radius: 8px;">action
                              <span class="caret"></span>
                              <span class="sr-only">Toggle Dropdown</span>
                            </button>
                            <ul class="dropdown-menu edit-options dropdown-menu-right dropdown-default" user="menu">
                                <li>
                                    <button type="button" data-id="{{$department->id}}" data-name="{{$department->name}}" class="edit-btn btn btn-link" data-toggle="modal" data-target="#editModal" ><i class="dripicons-document-edit"></i>  edit</button>
                                </li>
                                <li class="divider"></li>
                                {{ Form::open(['route' => ['departments.destroy', $department->id], 'method' => 'DELETE'] ) }}
                                <li>
                                  <button type="submit" class="btn btn-link" onclick="return confirmDelete()"><i class="dripicons-trash"></i> delete</button>
                                </li>
                                {{ Form::close() }}
                            </ul>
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

<!-- Create Modal -->
<div id="createModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
    <div role="document" class="modal-dialog">
      <div class="modal-content">
        {!! Form::open(['route' => 'departments.store', 'method' => 'post']) !!}
        <div class="modal-header d-flex align-items-center mb-4 pb-0" style="border-bottom: none;">
          <h5 id="exampleModalLabel" class="modal-title font-weight-bold" style="font-size: 1.25rem;"><i class="dripicons-plus text-indigo mr-2"></i>Add Department</h5>
          <button type="button" data-dismiss="modal" aria-label="Close" class="close text-muted" style="opacity: 1;"><span aria-hidden="true"><i class="dripicons-cross" style="font-size: 1.5rem;"></i></span></button>
        </div>
        <div class="modal-body px-4 pb-4">
          <p class="text-muted mb-4"><small><i class="fa fa-info-circle mr-1"></i> The field labels marked with * are required input fields.</small></p>
          <form>
            <div class="form-group">
                <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">name *</label>
                {{Form::text('name',null,array('required' => 'required', 'class' => 'form-control', 'placeholder' => 'Type department name...', 'style' => 'border-radius: 12px;'))}}
            </div>
            <div class="form-group mt-3">
              <input type="submit" value="submit" class="btn btn-info w-100" style="border-radius: 12px; font-weight: 700; text-transform: uppercase;">
            </div>
          </form>
        </div>
        {{ Form::close() }}
      </div>
    </div>
</div>
<!-- Edit Modal -->
<div id="editModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
  <div role="document" class="modal-dialog">
    <div class="modal-content">
        {{ Form::open(['route' => ['departments.update', 1], 'method' => 'PUT'] ) }}
      <div class="modal-header d-flex align-items-center mb-4 pb-0" style="border-bottom: none;">
        <h5 id="exampleModalLabel" class="modal-title font-weight-bold" style="font-size: 1.25rem;"><i class="dripicons-document-edit text-indigo mr-2"></i>Update Department</h5>
        <button type="button" data-dismiss="modal" aria-label="Close" class="close text-muted" style="opacity: 1;"><span aria-hidden="true"><i class="dripicons-cross" style="font-size: 1.5rem;"></i></span></button>
      </div>
      <div class="modal-body px-4 pb-4">
        <p class="text-muted mb-4"><small><i class="fa fa-info-circle mr-1"></i> The field labels marked with * are required input fields.</small></p>
            <div class="form-group">
                <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">name *</label>
                {{Form::text('name',null, array('required' => 'required', 'class' => 'form-control', 'style' => 'border-radius: 12px;'))}}
            </div>
            <input type="hidden" name="department_id">
            <div class="form-group mt-3">
                <input type="submit" value="submit" class="btn btn-info w-100" style="border-radius: 12px; font-weight: 700; text-transform: uppercase;">
              </div>
            </div>
      {{ Form::close() }}
    </div>
  </div>
</div>


@endsection

@push('scripts')
<script type="text/javascript">
    $("ul#hrm").siblings('a').attr('aria-expanded','true');
    $("ul#hrm").addClass("show");
    $("ul#hrm #dept-menu").addClass("active");

    var department_id = [];
    var user_verified = <?php echo json_encode(env('USER_VERIFIED')) ?>;

    $.ajaxSetup({
        headers: {
            'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
        }
    });

    function confirmDelete() {
      if (confirm("Are you sure want to delete?")) {
          return true;
      }
      return false;
    }
$(document).ready(function() {
    $('.edit-btn').on('click', function(){
        $("#editModal input[name='department_id']").val($(this).data('id'));
        $("#editModal input[name='name']").val($(this).data('name'));
    });
});

    $('#department-table').DataTable( {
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
                'targets': [0, 2]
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
                    rows: ':visible'
                },
                footer:true
            },
            {
                extend: 'csv',
                text: '<i title="export to csv" class="fa fa-file-text-o"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible'
                },
                footer:true
            },
            {
                extend: 'print',
                text: '<i title="print" class="fa fa-print"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible'
                },
                footer:true
            },
            {
                text: '<i title="delete" class="dripicons-cross"></i>',
                className: 'buttons-delete',
                action: function ( e, dt, node, config ) {
                    if(user_verified == '1') {
                        department_id.length = 0;
                        $(':checkbox:checked').each(function(i){
                            if(i){
                                department_id[i-1] = $(this).closest('tr').data('id');
                            }
                        });
                        if(department_id.length && confirm("Are you sure want to delete?")) {
                            $.ajax({
                                type:'POST',
                                url:'departments/deletebyselection',
                                data:{
                                    departmentIdArray: department_id
                                },
                                success:function(data){
                                    alert(data);
                                }
                            });
                            dt.rows({ page: 'current', selected: true }).remove().draw(false);
                        }
                        else if(!department_id.length)
                            alert('No department is selected!');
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
