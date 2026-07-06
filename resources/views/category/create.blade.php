@extends('layout.main') @section('content')

@if($errors->has('name'))
<div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ $errors->first('name') }}</div>
@endif
@if($errors->has('image'))
<div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ $errors->first('image') }}</div>
@endif
@if(session()->has('message'))
  <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('message') }}</div>
@endif
@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif

<style>
    .category-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 2rem;
        background: white;
        padding: 1.5rem 2rem;
        border-radius: 1.25rem;
        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
    }
    .category-header h2 {
        font-weight: 800;
        color: #1e293b;
        margin: 0;
        display: flex;
        align-items: center;
        gap: 0.75rem;
    }
    .category-header h2 i {
        color: #7c5cc4;
        background: rgba(124, 92, 196, 0.1);
        padding: 0.75rem;
        border-radius: 0.75rem;
    }
    .action-btns .btn {
        padding: 0.6rem 1.5rem;
        font-weight: 700;
        border-radius: 0.75rem;
        transition: all 0.3s ease;
        display: inline-flex;
        align-items: center;
        gap: 0.5rem;
    }
    .btn-add-cat {
        background: linear-gradient(135deg, #7c5cc4 0%, #6366f1 100%);
        color: white !important;
        border: none;
        box-shadow: 0 4px 12px rgba(124, 92, 196, 0.3);
    }
    .btn-add-cat:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 15px rgba(124, 92, 196, 0.4);
    }
    .btn-import-cat {
        background: white;
        color: #475569 !important;
        border: 1px solid #e2e8f0;
    }
    .btn-import-cat:hover {
        background: #f8fafc;
        border-color: #cbd5e0;
    }
    .table-container-premium {
        background: white;
        padding: 1.5rem;
        border-radius: 1.25rem;
        box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        border: 1px solid #f1f5f9;
    }
    #category-table {
        border-collapse: separate;
        border-spacing: 0 8px;
    }
    #category-table thead th {
        background: #f8fafc;
        border: none;
        color: #64748b;
        text-transform: uppercase;
        font-size: 0.75rem;
        font-weight: 800;
        letter-spacing: 0.05em;
        padding: 1rem;
    }
    #category-table tbody tr {
        transition: all 0.2s ease;
        box-shadow: 0 2px 4px rgba(0,0,0,0.02);
    }
    #category-table tbody tr:hover {
        background-color: #f1f5f9 !important;
        transform: scale(1.002);
    }
    #category-table td {
        padding: 1.25rem 1rem;
        vertical-align: middle;
        border-top: 1px solid #f1f5f9;
        border-bottom: 1px solid #f1f5f9;
        color: #334155;
        font-weight: 500;
    }
    #category-table td:first-child { border-left: 1px solid #f1f5f9; border-radius: 1rem 0 0 1rem; }
    #category-table td:last-child { border-right: 1px solid #f1f5f9; border-radius: 0 1rem 1rem 0; }
    
    .cat-img-wrapper {
        width: 50px;
        height: 50px;
        border-radius: 12px;
        overflow: hidden;
        border: 2px solid #fff;
        box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    }
    .dt-buttons button {
        background: #f8fafc !important;
        border: 1px solid #e2e8f0 !important;
        color: #3b82f6 !important; /* Professional Blue */
        border-radius: 8px !important;
        padding: 6px 12px !important;
        margin-right: 5px !important;
        transition: all 0.2s ease !important;
        font-weight: bold !important;
    }
    .dt-buttons button i {
        color: #3b82f6 !important; /* Ensure icons are specifically blue */
    }
    .dt-buttons button:hover {
        background: #3b82f6 !important;
        color: white !important;
        border-color: #3b82f6 !important;
    }
    .dt-buttons button:hover i {
        color: white !important;
    }
    .dataTables_paginate .paginate_button {
        border-radius: 8px !important;
        border: 1px solid #e2e8f0 !important;
        margin: 0 2px !important;
    }
    .dataTables_paginate .paginate_button.current {
        background: #7c5cc4 !important;
        color: white !important;
        border-color: #7c5cc4 !important;
    }
    .badge-soft-info { background: #e0f2fe; color: #0369a1; }
</style>

<section class="p-4 bg-light min-vh-100">
    <div class="container-fluid">
        <div class="category-header">
            <div>
                <h2><i class="dripicons-view-list"></i> Category list</h2>
                <p class="text-muted mb-0 mt-1">Organize your products with professional categorization.</p>
            </div>
            <div class="action-btns">
                <button type="button" class="btn btn-import-cat" data-toggle="modal" data-target="#importCategory"><i class="dripicons-copy"></i> Import</button>
                <button type="button" class="btn btn-add-cat" data-toggle="modal" data-target="#createModal"><i class="dripicons-plus"></i> Add Category</button>
            </div>
        </div>

        <div class="table-container-premium">
            <div class="table-responsive">
                <table id="category-table" class="table" style="width: 100%">
                    <thead>
                        <tr>
                            <th class="not-exported"></th>
                            <th>Image</th>
                            <th>Category</th>
                            <th>Parent Category</th>
                            <th>Products</th>
                            <th>Stock Qty</th>
                            <th>Stock Worth</th>
                            <th class="not-exported">Action</th>
                        </tr>
                    </thead>
                </table>
            </div>
        </div>
    </div>
</section>

<!-- Create Modal -->
<div id="createModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
    <div role="document" class="modal-dialog modal-lg">
      <div class="modal-content border-0 shadow-lg" style="border-radius: 1.5rem;">
        {!! Form::open(['route' => 'category.store', 'method' => 'post', 'files' => true]) !!}
        <div class="modal-header border-0 pb-0 pt-4 px-4">
          <h5 id="exampleModalLabel" class="modal-title font-weight-bold" style="color: #1e293b; font-size: 1.25rem;">
            <i class="dripicons-plus mr-2" style="color: #7c5cc4;"></i> Add New Category
          </h5>
          <button type="button" data-dismiss="modal" aria-label="Close" class="close" style="font-size: 1.5rem;"><span aria-hidden="true">&times;</span></button>
        </div>
        <div class="modal-body p-4">
            <p class="text-muted small mb-4 italic">The field labels marked with * are required input fields.</p>
            <div class="row">
                <div class="col-md-6 mb-3">
                    <div class="form-group">
                        <label class="font-weight-bold text-dark small text-uppercase">Category Name *</label>
                        {{Form::text('name',null,array('required' => 'required', 'class' => 'form-control rounded-lg py-3', 'placeholder' => 'Enter category name'))}}
                    </div>
                </div>
                <div class="col-md-6 mb-3">
                    <div class="form-group">
                        <label class="font-weight-bold text-dark small text-uppercase">Category Image</label>
                        <div class="custom-file">
                            <input type="file" name="image" class="custom-file-input" id="cat-image">
                            <label class="custom-file-label rounded-lg" for="cat-image">Choose file</label>
                        </div>
                    </div>
                </div>
                <div class="col-md-12 mb-4">
                    <div class="form-group">
                        <label class="font-weight-bold text-dark small text-uppercase">Parent Category</label>
                        {{Form::select('parent_id', $lims_categories, null, ['class' => 'form-control selectpicker rounded-lg','placeholder' => 'No Parent Category', 'data-live-search' => 'true'])}}
                    </div>
                </div>
            </div>
        </div>
        <div class="modal-footer border-0 p-4">
            <button type="button" class="btn btn-light btn-lg px-4 rounded-pill font-weight-bold mr-2" data-dismiss="modal">Cancel</button>
            <button type="submit" class="btn btn-add-cat btn-lg px-5 rounded-pill font-weight-bold">Create Category</button>
        </div>
        {{ Form::close() }}
      </div>
    </div>
</div>

<!-- Edit Modal -->
<div id="editModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
  <div role="document" class="modal-dialog modal-lg">
    <div class="modal-content border-0 shadow-lg" style="border-radius: 1.5rem;">
        {{ Form::open(['route' => ['category.update', 1], 'method' => 'PUT', 'files' => true] ) }}
      <div class="modal-header border-0 pb-0 pt-4 px-4">
        <h5 id="exampleModalLabel" class="modal-title font-weight-bold" style="color: #1e293b; font-size: 1.25rem;">
            <i class="dripicons-document-edit mr-2" style="color: #7c5cc4;"></i> Update Category
        </h5>
        <button type="button" data-dismiss="modal" aria-label="Close" class="close" style="font-size: 1.5rem;"><span aria-hidden="true">&times;</span></button>
      </div>
      <div class="modal-body p-4">
        <p class="text-muted small mb-4 italic">The field labels marked with * are required input fields.</p>
        <div class="row">
            <div class="col-md-6 mb-3">
                <div class="form-group">
                    <label class="font-weight-bold text-dark small text-uppercase">Category Name *</label>
                    {{Form::text('name',null, array('required' => 'required', 'class' => 'form-control rounded-lg py-3'))}}
                </div>
            </div>
            <input type="hidden" name="category_id">
            <div class="col-md-6 mb-3">
                <div class="form-group">
                    <label class="font-weight-bold text-dark small text-uppercase">Category Image</label>
                    <div class="custom-file">
                        <input type="file" name="image" class="custom-file-input" id="edit-cat-image">
                        <label class="custom-file-label rounded-lg" for="edit-cat-image">Choose file</label>
                    </div>
                </div>
            </div>
            <div class="col-md-12 mb-4">
                <div class="form-group">
                    <label class="font-weight-bold text-dark small text-uppercase">Parent Category</label>
                    <select name="parent_id" class="form-control selectpicker rounded-lg" id="parent" data-live-search="true">
                        <option value="">No parent</option>
                        @foreach($lims_category_all as $category)
                        <option value="{{$category->id}}">{{$category->name}}</option>
                        @endforeach
                    </select>
                </div>
            </div>
        </div>
      </div>
      <div class="modal-footer border-0 p-4">
        <button type="button" class="btn btn-light btn-lg px-4 rounded-pill font-weight-bold mr-2" data-dismiss="modal">Cancel</button>
        <button type="submit" class="btn btn-add-cat btn-lg px-5 rounded-pill font-weight-bold">Update Category</button>
      </div>
      {{ Form::close() }}
    </div>
  </div>
</div>

<!-- Import Modal -->
<div id="importCategory" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
    <div role="document" class="modal-dialog">
      <div class="modal-content border-0 shadow-lg" style="border-radius: 1.5rem;">
        {!! Form::open(['route' => 'category.import', 'method' => 'post', 'files' => true]) !!}
        <div class="modal-header border-0 pb-0 pt-4 px-4">
          <h5 id="exampleModalLabel" class="modal-title font-weight-bold" style="color: #1e293b; font-size: 1.25rem;">
            <i class="dripicons-copy mr-2" style="color: #7c5cc4;"></i> Import Categories
          </h5>
          <button type="button" data-dismiss="modal" aria-label="Close" class="close" style="font-size: 1.5rem;"><span aria-hidden="true">&times;</span></button>
        </div>
        <div class="modal-body p-4">
            <p class="text-muted small mb-3 italic">Follow the template structure: (name*, parent_category).</p>
            <div class="row">
                <div class="col-md-12 mb-4">
                    <div class="form-group">
                        <label class="font-weight-bold text-dark small text-uppercase">Upload CSV File *</label>
                        <div class="custom-file">
                            {{Form::file('file', array('class' => 'custom-file-input','required', 'id' => 'import-file'))}}
                            <label class="custom-file-label rounded-lg" for="import-file">Choose CSV file</label>
                        </div>
                    </div>
                </div>
                <div class="col-md-12">
                    <div class="p-3 rounded-lg border bg-light text-center">
                        <p class="text-muted small mb-2">Need a template?</p>
                        <a href="public/sample_file/sample_category.csv" class="btn btn-outline-info btn-block rounded-pill"><i class="dripicons-download"></i> Download Sample CSV</a>
                    </div>
                </div>
            </div>
        </div>
        <div class="modal-footer border-0 p-4">
            <button type="button" class="btn btn-light btn-lg px-4 rounded-pill font-weight-bold mr-2" data-dismiss="modal">Cancel</button>
            <button type="submit" class="btn btn-add-cat btn-lg px-5 rounded-pill font-weight-bold">Import Now</button>
        </div>
        {{ Form::close() }}
      </div>
    </div>
</div>


@endsection
@push('scripts')
<script type="text/javascript">
    $("ul#product").siblings('a').attr('aria-expanded','true');
    $("ul#product").addClass("show");
    $("ul#product #category-menu").addClass("active");

    function confirmDelete() {
      if (confirm("If you delete category all products under this category will also be deleted. Are you sure want to delete?")) {
          return true;
      }
      return false;
    }

    var category_id = [];
    var user_verified = <?php echo json_encode(env('USER_VERIFIED')) ?>;

    $.ajaxSetup({
        headers: {
            'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
        }
    });
    $(document).on("click", ".open-EditCategoryDialog", function(){
          var url ="category/";
          var id = $(this).data('id').toString();
          url = url.concat(id).concat("/edit");

          $.get(url, function(data){
            $("#editModal input[name='name']").val(data['name']);
            $("#editModal select[name='parent_id']").val(data['parent_id']);
            $("#editModal input[name='category_id']").val(data['id']);
            $('.selectpicker').selectpicker('refresh');
          });
    });

    $('#category-table').DataTable( {
        "processing": true,
        "serverSide": true,
        "ajax":{
            url:"category/category-data",
            dataType: "json",
            type:"post"
        },
        "createdRow": function( row, data, dataIndex ) {
            $(row).attr('data-id', data['id']);
        },
        "columns": [
            {"data": "key"},
            {"data": "image"},
            {"data": "name"},
            {"data": "parent_id"},
            {"data": "number_of_product"},
            {"data": "stock_qty"},
            {"data": "stock_worth"},
            {"data": "options"},
        ],
        'language': {
            'lengthMenu': '_MENU_ records per page',
             "info":      '<small>Showing _START_ - _END_ (_TOTAL_)</small>',
            "search":  'Search',
            'paginate': {
                    'previous': '<i class="dripicons-chevron-left"></i>',
                    'next': '<i class="dripicons-chevron-right"></i>'
            }
        },
        order:[['2', 'asc']],
        'columnDefs': [
            {
                "orderable": false,
                'targets': [0, 1, 3, 4, 5, 6, 7]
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
                        category_id.length = 0;
                        $(':checkbox:checked').each(function(i){
                            if(i){
                                category_id[i-1] = $(this).closest('tr').data('id');
                            }
                        });
                        if(category_id.length && confirm("If you delete category all products under this category will also be deleted. Are you sure want to delete?")) {
                            $.ajax({
                                type:'POST',
                                url:'category/deletebyselection',
                                data:{
                                    categoryIdArray: category_id
                                },
                                success:function(data){
                                    dt.rows({ page: 'current', selected: true }).deselect();
                                    dt.rows({ page: 'current', selected: true }).remove().draw(false);
                                }
                            });
                        }
                        else if(!category_id.length)
                            alert('No category is selected!');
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
