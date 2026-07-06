@extends('layout.main') @section('content')
@if($errors->has('code'))
<div class="alert alert-danger alert-dismissible text-center">
    <button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ $errors->first('code') }}</div>
@endif
@if(session()->has('message'))
  <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('message') }}</div>
@endif
@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif


<style>
    .card {
        border-radius: 24px;
        border: none;
        box-shadow: 0 10px 40px rgba(0,0,0,0.04);
        margin-top: 1.5rem;
    }
    .card-header {
        background: transparent;
        border-bottom: 1px solid #f1f5f9;
        padding: 2rem;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    .card-header h4 {
        margin: 0;
        font-weight: 800;
        color: #1e293b;
        letter-spacing: -0.025em;
        font-size: 1.5rem;
    }

    .btn-info {
        background: #4f46e5;
        border: none;
        padding: 0.75rem 1.5rem;
        font-weight: 700;
        border-radius: 12px;
        box-shadow: 0 10px 15px -3px rgba(79, 70, 229, 0.3);
        transition: all 0.3s;
        color: white;
    }
    .btn-info:hover {
        background: #4338ca;
        transform: translateY(-2px);
        box-shadow: 0 20px 25px -5px rgba(79, 70, 229, 0.4);
        color: white;
    }
    
    .btn-primary {
        background: #fff;
        border: 2px solid #e2e8f0;
        padding: 0.75rem 1.5rem;
        font-weight: 700;
        border-radius: 12px;
        transition: all 0.3s;
        color: #475569;
    }
    .btn-primary:hover {
        background: #f8fafc;
        border-color: #cbd5e1;
        color: #1e293b;
    }

    .table thead th {
        background: #f8fafc;
        color: #64748b;
        font-weight: 700;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.05em;
        border: none;
        padding: 1.25rem 1rem;
    }
    .table tbody td {
        padding: 1.5rem 1rem;
        vertical-align: middle;
        border-bottom: 1px solid #f1f5f9;
        color: #1e293b;
        font-size: 0.95rem;
    }

    .modal-content {
        border-radius: 24px;
        border: none;
        box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.15);
    }
    .modal-header {
        border-bottom: 1px solid #f1f5f9;
        padding: 2rem;
    }
    .modal-title {
        font-weight: 800;
        color: #1e293b;
        font-size: 1.25rem;
    }
    .modal-body {
        padding: 2.5rem;
    }
    
    .form-control {
        border-radius: 12px;
        border: 1.5px solid #e2e8f0;
        padding: 0.75rem 1rem;
        transition: all 0.2s;
    }
    .form-control:focus {
        border-color: #4f46e5;
        box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.1);
    }
    
    .badge-soft {
        padding: 0.5rem 1rem;
        border-radius: 10px;
        font-weight: 700;
        font-size: 0.8rem;
    }

    .dropdown-menu {
        border-radius: 16px;
        padding: 0.5rem;
        border: 1px solid #f1f5f9;
        box-shadow: 0 20px 25px -5px rgba(0,0,0,0.1);
    }
    .dropdown-item {
        border-radius: 10px;
        padding: 0.6rem 1rem;
        font-weight: 600;
        color: #475569;
        transition: all 0.2s;
    }
    .dropdown-item:hover {
        background: #f8fafc;
        color: #4f46e5;
    }
</style>

<div class="side-navbar-wrapper">
    <section>
        <div class="container-fluid">
            <div class="card">
                <div class="card-header">
                    <h4><i class="dripicons-tags mr-2 text-indigo"></i> Expense Categories</h4>
                    <div class="btn-group">
                        <button class="btn btn-info mr-2 shadow-sm" data-toggle="modal" data-target="#createModal">
                            <i class="dripicons-plus mr-2"></i> Add Category
                        </button>
                        <button class="btn btn-primary shadow-sm" data-toggle="modal" data-target="#importExpenseCategory">
                            <i class="dripicons-copy mr-2"></i> Import CSV
                        </button>
                    </div>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table id="expense_category-table" class="table table-hover mb-0">
                            <thead>
                                <tr>
                                    <th class="not-exported" width="40"></th>
                                    <th>Category Code</th>
                                    <th>Display Name</th>
                                    <th class="not-exported text-right" width="120">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($lims_expense_category_all as $key=>$expense_category)
                                <tr data-id="{{$expense_category->id}}">
                                    <td>{{$key}}</td>
                                    <td><span class="badge badge-light px-3 py-2 font-weight-bold">{{ $expense_category->code }}</span></td>
                                    <td><span class="font-weight-bold text-dark">{{ $expense_category->name }}</span></td>
                                    <td class="text-right">
                                        <div class="btn-group">
                                            <button type="button" class="btn btn-outline-primary btn-sm rounded-pill px-3 dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Options
                                            </button>
                                            <ul class="dropdown-menu edit-options dropdown-menu-right shadow-lg border-0" user="menu">
                                                <li>
                                                    <button type="button" data-id="{{$expense_category->id}}" class="open-Editexpense_categoryDialog dropdown-item text-primary" data-toggle="modal" data-target="#editModal">
                                                        <i class="dripicons-document-edit mr-2"></i> Edit Category
                                                    </button>
                                                </li>
                                                <li class="divider my-1"></li>
                                                {{ Form::open(['route' => ['expense_categories.destroy', $expense_category->id], 'method' => 'DELETE'] ) }}
                                                <li>
                                                    <button type="submit" class="dropdown-item text-danger w-100 text-left border-0 bg-transparent" onclick="return confirmDelete()">
                                                        <i class="dripicons-trash mr-2"></i> Delete Category
                                                    </button>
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
        </div>
    </section>
</div>

<div id="createModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
    <div role="document" class="modal-dialog">
      <div class="modal-content">
        {!! Form::open(['route' => 'expense_categories.store', 'method' => 'post', 'files' => true]) !!}
        <div class="modal-header">
          <h5 id="exampleModalLabel" class="modal-title"><i class="dripicons-plus mr-2"></i> Add Expense Category</h5>
          <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i class="dripicons-cross"></i></span></button>
        </div>
        <div class="modal-body">
          <p class="text-muted small mb-4 italic">Labels marked with * are required.</p>
            <div class="form-group">
                <label class="font-weight-bold text-dark">Code *</label>
                <div class="input-group">
                    {{Form::text('code',null,array('required' => 'required', 'class' => 'form-control', 'placeholder' => 'Type expense category code...'))}}
                    <div class="input-group-append">
                        <button id="genbutton" type="button" class="btn btn-outline-secondary">Generate</button>
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="font-weight-bold text-dark">Name *</label>
                {{Form::text('name',null,array('required' => 'required', 'class' => 'form-control', 'placeholder' => 'Type expense category name...'))}}
            </div>
            <input type="hidden" name="is_active" value="1">
            <div class="form-group mt-4 text-right">
              <button type="submit" class="btn btn-info px-4">Save Category</button>
            </div>
        </div>
        {{ Form::close() }}
      </div>
    </div>
</div>

<div id="editModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
  <div role="document" class="modal-dialog">
    <div class="modal-content">
        {{ Form::open(['route' => ['expense_categories.update', 1], 'method' => 'PUT', 'files' => true] ) }}
      <div class="modal-header">
        <h5 id="exampleModalLabel" class="modal-title"><i class="dripicons-document-edit mr-2"></i> Update Expense Category</h5>
        <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i class="dripicons-cross"></i></span></button>
      </div>
      <div class="modal-body">
        <p class="text-muted small mb-4 italic">Labels marked with * are required.</p>
            <div class="form-group">
                <label class="font-weight-bold text-dark">Code *</label>
                {{Form::text('code',null,array('required' => 'required', 'class' => 'form-control', 'placeholder' => 'Type expense category code...'))}}
            </div>
            <div class="form-group">
                <label class="font-weight-bold text-dark">Name *</label>
                {{Form::text('name',null,array('required' => 'required', 'class' => 'form-control', 'placeholder' => 'Type expense category name...'))}}
            </div>
        <input type="hidden" name="expense_category_id">
        <div class="form-group mt-4 text-right">
            <button type="submit" class="btn btn-info px-4">Update Category</button>
          </div>
        </div>
      {{ Form::close() }}
    </div>
  </div>
</div>

<div id="importExpenseCategory" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
    <div role="document" class="modal-dialog">
      <div class="modal-content">
        {!! Form::open(['route' => 'expense_category.import', 'method' => 'post', 'files' => true]) !!}
        <div class="modal-header">
          <h5 id="exampleModalLabel" class="modal-title"><i class="dripicons-copy mr-2"></i> Import Expense Category</h5>
          <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i class="dripicons-cross"></i></span></button>
        </div>
        <div class="modal-body">
            <p class="text-muted small mb-4 italic">Labels marked with * are required.</p>
           <p class="bg-light p-3 rounded text-muted small mb-4">The correct column order is <strong>(code*, name*)</strong> and you must follow this.</p>

            <div class="row">
                <div class="col-md-12 mb-3">
                    <div class="form-group">
                        <label class="font-weight-bold text-dark">Upload CSV File *</label>
                        {{Form::file('file', array('class' => 'form-control','required'))}}
                    </div>
                </div>
                <div class="col-md-12">
                    <div class="form-group">
                        <label class="font-weight-bold text-dark d-block">Download Sample</label>
                        <a href="public/sample_file/sample_expense_category.csv" class="btn btn-outline-primary btn-block"><i class="dripicons-download mr-1"></i> Sample File</a>
                    </div>
                </div>
            </div>
            <div class="form-group mt-4 text-right">
                <button type="submit" class="btn btn-info px-4">Import Categories</button>
            </div>
        </div>
        {{ Form::close() }}
      </div>
    </div>
</div>


@endsection

@push('scripts')
<script type="text/javascript">

    $("ul#expense").siblings('a').attr('aria-expanded','true');
    $("ul#expense").addClass("show");
    $("ul#expense #exp-cat-menu").addClass("active");

    var expense_category_id = [];
    var user_verified = <?php echo json_encode(env('USER_VERIFIED')) ?>;

    $.ajaxSetup({
        headers: {
            'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
        }
    });

    $('#genbutton').on("click", function(){
      $.get('expense_categories/gencode', function(data){
        $("input[name='code']").val(data);
      });
    });

    $(document).ready(function() {
        $(document).on('click', '.open-Editexpense_categoryDialog', function() {
            var url = "expense_categories/"
            var id = $(this).data('id').toString();
            url = url.concat(id).concat("/edit");
            $.get(url, function(data) {
                $("input[name='code']").val(data['code']);
                $("input[name='name']").val(data['name']);
                $("input[name='expense_category_id']").val(data['id']);
            });
        });
    })

function confirmDelete() {
    if (confirm("Are you sure want to delete?")) {
        return true;
    }
    return false;
}

    $('#expense_category-table').DataTable( {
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
                'targets': [0, 3]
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
                    stripHtml: false
                },
                customize: function(doc) {
                    for (var i = 1; i < doc.content[1].table.body.length; i++) {
                        if (doc.content[1].table.body[i][0].text.indexOf('<img src=') !== -1) {
                            var imagehtml = doc.content[1].table.body[i][0].text;
                            var regex = /<img.*?src=['"](.*?)['"]/;
                            var src = regex.exec(imagehtml)[1];
                            var tempImage = new Image();
                            tempImage.src = src;
                            var canvas = document.createElement("canvas");
                            canvas.width = tempImage.width;
                            canvas.height = tempImage.height;
                            var ctx = canvas.getContext("2d");
                            ctx.drawImage(tempImage, 0, 0);
                            var imagedata = canvas.toDataURL("image/png");
                            delete doc.content[1].table.body[i][0].text;
                            doc.content[1].table.body[i][0].image = imagedata;
                            doc.content[1].table.body[i][0].fit = [30, 30];
                        }
                    }
                },
            },
            {
                extend: 'csv',
                text: '<i title="export to csv" class="fa fa-file-text-o"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible',
                    format: {
                        body: function ( data, row, column, node ) {
                            if (column === 0 && (data.indexOf('<img src=') !== -1)) {
                                var regex = /<img.*?src=['"](.*?)['"]/;
                                data = regex.exec(data)[1];
                            }
                            return data;
                        }
                    }
                },
            },
            {
                extend: 'print',
                text: '<i title="print" class="fa fa-print"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible',
                    stripHtml: false
                },
            },
            {
                text: '<i title="delete" class="dripicons-cross"></i>',
                className: 'buttons-delete',
                action: function ( e, dt, node, config ) {
                    if(user_verified == '1') {
                        expense_category_id.length = 0;
                        $(':checkbox:checked').each(function(i){
                            if(i){
                                expense_category_id[i-1] = $(this).closest('tr').data('id');
                            }
                        });
                        if(expense_category_id.length && confirm("Are you sure want to delete?")) {
                            $.ajax({
                                type:'POST',
                                url:'expense_categories/deletebyselection',
                                data:{
                                    expense_categoryIdArray: expense_category_id
                                },
                                success:function(data){
                                    alert(data);
                                }
                            });
                            dt.rows({ page: 'current', selected: true }).remove().draw(false);
                        }
                        else if(!expense_category_id.length)
                            alert('No expense category is selected!');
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
