<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class SystemLogController extends Controller
{
    public function index()
    {
        $role = \App\Roles::find(\Auth::user()->role_id);
        if ($role->id > 2) {
            return redirect()->back()->with('not_permitted', 'Sorry! You are not allowed to access this module');
        }
        
        $users = \App\SystemLog::select('user_name')->distinct()->pluck('user_name');
        $modules = \App\SystemLog::select('module_name')->distinct()->pluck('module_name');

        return view('system_log.index', compact('users', 'modules'));
    }

    public function logData(Request $request)
    {
        $columns = array(
            1 => 'log_date',
            2 => 'log_time',
            3 => 'user_name',
            4 => 'module_name',
            5 => 'action_type',
            6 => 'description',
        );

        $query = \App\SystemLog::query();

        if ($request->input('start_date') && $request->input('end_date')) {
            $query->whereDate('log_date', '>=', $request->input('start_date'))
                  ->whereDate('log_date', '<=', $request->input('end_date'));
        }

        if ($request->input('user_name')) {
            $query->where('user_name', $request->input('user_name'));
        }

        if ($request->input('action_type')) {
            $query->where('action_type', $request->input('action_type'));
        }

        if ($request->input('module_name')) {
            $query->where('module_name', $request->input('module_name'));
        }

        $totalData = $query->count();
        $totalFiltered = $totalData;

        if ($request->input('length') != -1)
            $limit = $request->input('length');
        else
            $limit = $totalData;

        $start = $request->input('start');
        $order = $columns[$request->input('order.0.column')];
        $dir = $request->input('order.0.dir');

        if (empty($request->input('search.value'))) {
            $logs = $query->offset($start)
                          ->limit($limit)
                          ->orderBy($order, $dir)
                          ->get();
        } else {
            $search = $request->input('search.value');
            $query->where(function($q) use ($search) {
                $q->where('log_date', 'LIKE', "%{$search}%")
                  ->orWhere('user_name', 'LIKE', "%{$search}%")
                  ->orWhere('module_name', 'LIKE', "%{$search}%")
                  ->orWhere('action_type', 'LIKE', "%{$search}%")
                  ->orWhere('description', 'LIKE', "%{$search}%");
            });

            $totalFiltered = $query->count();
            $logs = $query->offset($start)
                          ->limit($limit)
                          ->orderBy($order, $dir)
                          ->get();
        }

        $data = array();
        if (!empty($logs)) {
            foreach ($logs as $key => $log) {
                $nestedData['id'] = $log->id;
                $nestedData['key'] = $key;
                $nestedData['log_date'] = date(config('date_format'), strtotime($log->log_date));
                $nestedData['log_time'] = $log->log_time;
                $nestedData['user_name'] = $log->user_name;
                $nestedData['module_name'] = $log->module_name;
                
                // Styling the action badge
                $action_badge = '';
                if ($log->action_type == 'CREATE') $action_badge = '<span class="badge badge-success">CREATE</span>';
                elseif ($log->action_type == 'UPDATE') $action_badge = '<span class="badge badge-warning">UPDATE</span>';
                elseif ($log->action_type == 'DELETE') $action_badge = '<span class="badge badge-danger">DELETE</span>';
                else $action_badge = '<span class="badge badge-secondary">' . $log->action_type . '</span>';
                
                $nestedData['action_type'] = $action_badge;
                $nestedData['description'] = $log->description;
                $data[] = $nestedData;
            }
        }

        $json_data = array(
            "draw"            => intval($request->input('draw')),
            "recordsTotal"    => intval($totalData),
            "recordsFiltered" => intval($totalFiltered),
            "data"            => $data
        );

        echo json_encode($json_data);
    }
}
