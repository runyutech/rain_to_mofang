  <section class="admin-main">
    <style>
      .batch-operate-fab-wrap{position:fixed;right:30px;bottom:30px;z-index:1050;display:flex;align-items:center;cursor:pointer;}
      .batch-operate-fab{position:relative;width:60px;height:60px;border-radius:50%;background:#dc3545;color:#fff;border:none;box-shadow:0 6px 16px rgba(0,0,0,.25);display:flex;align-items:center;justify-content:center;font-size:22px;cursor:pointer;transition:transform .15s ease,box-shadow .15s ease;}
      .batch-operate-fab-wrap:hover .batch-operate-fab{transform:translateY(-2px);box-shadow:0 10px 22px rgba(0,0,0,.3);color:#fff;}
      .batch-operate-fab:disabled{opacity:.45;cursor:not-allowed;box-shadow:none;transform:none;}
      .batch-operate-fab.has-selection{animation:batchFabPulse 1.8s infinite;}
      @keyframes batchFabPulse{0%{box-shadow:0 6px 16px rgba(220,53,69,.35),0 0 0 0 rgba(220,53,69,.5);}70%{box-shadow:0 6px 16px rgba(220,53,69,.35),0 0 0 14px rgba(220,53,69,0);}100%{box-shadow:0 6px 16px rgba(220,53,69,.35),0 0 0 0 rgba(220,53,69,0);}}
      .batch-operate-fab-label{margin-right:10px;padding:6px 14px;border-radius:20px;background:#fff;color:#dc3545;border:1px solid #dc3545;font-size:13px;font-weight:600;white-space:nowrap;box-shadow:0 4px 12px rgba(0,0,0,.12);cursor:pointer;}
      .batch-operate-fab-wrap.is-disabled .batch-operate-fab-label{color:#8a8a8a;border-color:#c9c9c9;background:#f5f5f5;cursor:not-allowed;}
      .batch-operate-fab-badge{position:absolute;top:-4px;right:-4px;min-width:22px;height:22px;padding:0 6px;border-radius:11px;background:#fff;color:#dc3545;font-size:12px;font-weight:600;line-height:22px;text-align:center;display:none;}
      .batch-operate-fab.has-selection .batch-operate-fab-badge{display:block;}
    </style>
    <div class="batch-operate-fab-wrap is-disabled" id="batchOperateFabWrap" title="批量操作">
      <span class="batch-operate-fab-label" id="batchOperateFabLabel">请先勾选商品</span>
      <button type="button" class="batch-operate-fab" id="batchOperateFab" data-toggle="modal" data-target="#operate" title="批量操作" disabled>
        <i class="fas fa-tasks"></i>
        <span class="batch-operate-fab-badge" id="selected-count-badge">0</span>
      </button>
    </div>
    <div class="container-fluid">
      <div class="page-container">
        <div class="card">
          <div class="card-body">
            <div class="card-title row"> <div style="padding:0 15px;">{$Title}</div>
              <div class="col-lg-8 col-md-12 col-sm-12">
                {foreach $PluginsAdminMenu as $v}
                  {if $v['custom']}
                    <span  class="ml-2"><a  class="h5" href="{$v.url}" target="_blank">{$v.name}</a></span>
                  {else/}
                    <span  class="ml-2"> <a  class="h5" href="{$v.url}">{$v.name}</a></span>
                  {/if}
                {/foreach}
              </div>
            </div>
            <div class="tab-content mt-4">
              <div class="table-body table-responsive">
                <div class="mb-2">
                  <button type="button" class="btn btn-outline-primary btn-sm" id="selectAllRows">全选</button>
                  <button type="button" class="btn btn-outline-success btn-sm" id="selectImportedRows">全选已导入</button>
                  <button type="button" class="btn btn-outline-info btn-sm" id="selectNotImportedRows">全选未导入</button>
                </div>
                <table class="table table-bordered table-hover">
                  <caption>选中的项目： <span id="selected-count" class="text-muted">未选择</span></caption>
                  <thead class="thead-light">
                    <tr>
                      <th class="checkbox">
                        <div class="custom-control custom-checkbox">
                          <input type="checkbox" class="custom-control-input" id="customCheckHead" name="headCheckbox">
                          <label class="custom-control-label" for="customCheckHead">&nbsp;</label>
                        </div>
                      </th>
                      <th class="center t1">ID </th>
                      <th>区域</th>
                      <th>配置</th>
                      <th class="t4">中文名</th>
                      <th>库存</th>
                      <th class="center t5">操作</th>
                      <th class="center t1">ID </th>
                      <th>分组</th>
                      <th class="t4">名称</th>
                      <th>库存</th>
                    </tr>
                  </thead>
                  <tbody id="table-body">
                    
                  </tbody>
                </table>
              </div>
              <div id="list-loading" class="text-center py-4">
                <div class="spinner-border text-primary" role="status"><span class="sr-only">加载中</span></div>
                <div class="mt-2 text-muted">正在加载雨云套餐数据，请稍候……</div>
              </div>
              <div id="list-load-error" class="alert alert-danger" style="display:none;"></div>
            </div>
          </div>
        </div>
      </div>
    </div>
 	<div class="modal fade" id="operate" tabindex="-1" role="dialog" aria-labelledby="operateModalLabel"
		aria-hidden="true">
		<div class="modal-dialog " role="document">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="exampleModalLabel">执行操作</h5>
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
				<div class="modal-body">
					<form class="form">
						<div class="form-group row invalid">
							确认后先检查未知分区，再开始同步；每批最多处理 5 项。
						</div>
					</form>
					<div id="navigation-option-group" class="form-group" style="display:none;">
						<label for="nav_item_id">会员中心导航选项</label>
						<select id="nav_item_id" class="form-control" disabled>
							<option value="" selected disabled>请选择导航选项</option>
						</select>
						<small id="nav-menu-help" class="form-text text-muted">正在读取会员中心导航……</small>
					</div>
					<div id="unknown-region-inputs" class="form-group" style="display:none;"></div>
					<div id="operation-progress" style="display:none;">
						<div class="progress">
							<div id="operation-progress-bar" class="progress-bar progress-bar-striped progress-bar-animated" role="progressbar" style="width:0%;" aria-valuenow="0" aria-valuemin="0" aria-valuemax="100"></div>
						</div>
						<div id="operation-progress-text" class="mt-2 text-muted"></div>
					</div>
					<div id="operation-result" class="mt-2"></div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-outline-secondary" data-dismiss="modal">关闭</button>
					<button type="button" class="btn btn-primary" id="confirm_operation">确定</button>
				</div>
			</div>
		</div>
	</div>
    <script>
        $(document).ready(function() {
            $('#customCheckHead').change(function() {
                $('.row-checkbox:not(:disabled)').prop('checked', $(this).is(':checked'));
                syncSelectionState();
            });
            $('#selectAllRows').click(function() {
                selectRows('all');
            });
            $('#selectImportedRows').click(function() {
                selectRows('imported');
            });
            $('#selectNotImportedRows').click(function() {
                selectRows('notimported');
            });
            $('#batchOperateFabLabel').click(function() {
                if($('#batchOperateFab').prop('disabled')) return;
                $('#operate').modal('show');
            });
            $(document).on('change', '.row-checkbox', syncSelectionState);
            function selectRows(type) {
                var $rows = $('.row-checkbox:not(:disabled)');
                if(type === 'imported') {
                    $rows = $rows.filter(function() { return $(this).closest('tr').attr('data-imported') === '1'; });
                } else if(type === 'notimported') {
                    $rows = $rows.filter(function() { return $(this).closest('tr').attr('data-imported') === '0'; });
                }
                if(type === 'all') {
                    var checkAll = $rows.length === 0 || $rows.filter(':checked').length !== $rows.length;
                    $rows.prop('checked', checkAll);
                } else {
                    var check = $rows.length > 0 && $rows.filter(':checked').length !== $rows.length;
                    $('.row-checkbox').prop('checked', false);
                    $rows.prop('checked', check);
                }
                syncSelectionState();
            }
            function syncSelectionState() {
                var $all = $('.row-checkbox:not(:disabled)');
                var $checked = $all.filter(':checked');
                $('#customCheckHead').prop('checked', $all.length > 0 && $checked.length === $all.length);
                $('#selected-count').text($checked.length > 0 ? '已选 ' + $checked.length + ' 项' : '未选择');
                $('#selected-count-badge').text($checked.length);
                $('#batchOperateFab').toggleClass('has-selection', $checked.length > 0).prop('disabled', $checked.length === 0);
                $('#batchOperateFabWrap').toggleClass('is-disabled', $checked.length === 0);
                $('#batchOperateFabLabel').text($checked.length > 0 ? '批量操作' : '请先勾选商品');
            }
            var operationRunning = false;
            var syncFinished = false;
            var preflightDone = false;
            var navigationLoaded = false;
            var navigationRequired = false;
            var navigationLoading = false;
            var navigationOptionsAvailable = false;
            var selectedIds = [];
            var unknownRegions = [];
            var regionNames = [];
            var $navMenu = $('#nav_item_id');
            var clientMenuId = 0;
            var navigationProductName = '裸金属物理机';

            function unwrapResponse(response) {
                if(response && response.status === 200) return response.data;
                if(response && response.code === 200) return response.data;
                throw new Error((response && response.msg) || '读取导航数据失败');
            }
            function asArray(value) {
                if(Array.isArray(value)) return value;
                if(value && typeof value === 'object') return Object.keys(value).map(function(key) {
                    var item = value[key];
                    return item && typeof item === 'object' && item.id == null
                        ? Object.assign({}, item, {id: key}) : item;
                });
                return [];
            }
            function menuRows(data) {
                if(Array.isArray(data)) return data;
                if(!data || typeof data !== 'object') return [];
                if(data.list) return asArray(data.list);
                if(data.data) {
                    if(Array.isArray(data.data)) return data.data;
                    if(data.data.list) return asArray(data.data.list);
                }
                return [];
            }
            function getNavigationOptions(navList) {
                if(typeof navList === 'string') {
                    try {
                        navList = JSON.parse(navList);
                    } catch(error) {
                        return [];
                    }
                }
                var options = [];
                var hasProductServices = false;
                function visit(nodes, parents) {
                    asArray(nodes).forEach(function(node) {
                        if(!node || typeof node !== 'object') return;
                        var path = parents.concat(node.name ? [node.name] : []);
                        if(Number(node.nav_type) === 0 && node.nav_type_name === '系统页面' && node.name === '产品与服务') {
                            hasProductServices = true;
                        }
                        if(Number(node.nav_type) === 2 && node.id != null) {
                            options.push({id:node.id, name:path.join(' / ') || ('导航 #' + node.id), itemName:node.name});
                        }
                        if(node.son) visit(node.son, path);
                    });
                }
                visit(navList, []);
                return {options:options, hasProductServices:hasProductServices};
            }
            function loadNavigation() {
                if(navigationLoading || (navigationLoaded && navigationOptionsAvailable)) return;
                navigationLoading = true;
                navigationLoaded = false;
                navigationOptionsAvailable = false;
                $navMenu.prop('disabled', true).empty().append($('<option>').val('').text('请选择导航选项'));
                var timestamp = Date.now();
                $.when(
                    $.ajax({
                        url: 'menus/getMenuList?request_time=' + timestamp + '&languagesys=CN',
                        type: 'POST',
                        dataType: 'json',
                        data: {limit:50, page:1}
                    }),
                    $.ajax({
                        url: 'menus/getMenuType?request_time=' + timestamp + '&languagesys=CN',
                        type: 'POST',
                        dataType: 'json'
                    })
                ).done(function(menuListResult, menuTypeResult) {
                    try {
                        var allMenus = menuRows(unwrapResponse(menuListResult[0]));
                        var menuTypes = asArray(unwrapResponse(menuTypeResult[0]));
                        var clientType = menuTypes.find(function(item) { return item && item.type === 'client'; });
                        if(!clientType) throw new Error('没有配置会员中心（client）导航');
                        clientMenuId = Number(clientType.menuid) || 0;
                        var clientMenu = allMenus.find(function(item) {
                            return item && String(item.id) === String(clientType.menuid);
                        });
                        if(!clientMenu) throw new Error('没有找到会员中心导航数据');
                        var navigation = getNavigationOptions(clientMenu.nav_list);
                        var options = navigation.options;
                        var seen = {};
                        $navMenu.empty().append($('<option>').val('').text('请选择导航选项'));
                        options.forEach(function(item) {
                            if(!item || item.id == null || seen[String(item.id)]) return;
                            seen[String(item.id)] = true;
                            $navMenu.append($('<option>').val(item.id).text(item.name));
                        });
                        var existingOption = options.find(function(item) { return item.itemName === navigationProductName; });
                        if(existingOption) {
                            $navMenu.val(String(existingOption.id));
                        } else {
                            var createMode = navigation.hasProductServices ? 'auto_service' : 'auto_root';
                            var createLabel = navigation.hasProductServices
                                ? '产品与服务 / ' + navigationProductName + '（自动创建）'
                                : navigationProductName + '（自动创建）';
                            $navMenu.append($('<option>').val(createMode).text(createLabel)).val(createMode);
                        }
                        navigationOptionsAvailable = true;
                        $('#nav-menu-help').text(existingOption
                            ? '已自动选择“' + navigationProductName + '”导航选项。'
                            : '未找到同名选项，已选择自动创建导航。');
                    } catch(error) {
                        navigationOptionsAvailable = false;
                        clientMenuId = 0;
                        $navMenu.empty().append($('<option>').val('').text('请选择导航选项'));
                        $('#nav-menu-help').text(error.message || '读取导航失败，请检查配置后重试。');
                    }
                    navigationLoading = false;
                    navigationLoaded = true;
                    $navMenu.prop('disabled', !navigationOptionsAvailable);
                }).fail(function() {
                    navigationLoading = false;
                    navigationOptionsAvailable = false;
                    clientMenuId = 0;
                    $navMenu.empty().append($('<option>').val('').text('请选择导航选项'));
                    $('#nav-menu-help').text('获取会员中心导航失败，请检查配置后重试。');
                    navigationLoaded = true;
                    $navMenu.prop('disabled', true);
                });
            }
            function updateProgress(done, text) {
                var percent = selectedIds.length ? Math.floor(done * 100 / selectedIds.length) : 0;
                $('#operation-progress-bar').css('width', percent + '%').attr('aria-valuenow', percent);
                $('#operation-progress-text').text(text);
            }
            function getCheckedPlanIds() {
                var ids = [];
                $('.row-checkbox:checked').each(function() {
                    ids.push($(this).closest('tr').find('td.center:eq(0)').text().trim());
                });
                return ids;
            }
            function needsNavigation(ids) {
                return ids.some(function(id) {
                    return !Object.prototype.hasOwnProperty.call(this_products, id);
                });
            }
            function validateNavigationSelection() {
                if(!navigationRequired) return true;
                var message = '';
                if(!navigationLoaded) message = '正在读取会员中心导航，请稍候。';
                else if(!navigationOptionsAvailable) message = '读取会员中心导航失败或没有可用选项，请检查导航配置后重试。';
                else if(!$navMenu.val()) message = '新增商品必须选择一个会员中心导航选项。';
                if(message) {
                    $('#operation-result').removeClass('text-success').addClass('text-danger').text(message);
                    return false;
                }
                return true;
            }
            function stopWithError(message, start, end) {
                operationRunning = false;
                $('#confirm_operation').prop('disabled', false).text('重试同步');
                $('#operation-result').removeClass('text-success').addClass('text-danger')
                    .text('批次 ' + start + '-' + end + ' 失败：' + message + '。当前批次可能部分完成；重试会重新执行全部已选项目。');
            }
            function startSync(names) {
                regionNames = names;
                operationRunning = true;
                $('#confirm_operation').prop('disabled', true).text('同步中...');
                $('#operation-result').removeClass('text-danger text-success').text('');
                $('#operation-progress').show();
                var batchSize = 5;
                var navigationWarning = false;
                function runBatch(offset) {
                    if(offset >= selectedIds.length) {
                        updateProgress(selectedIds.length, '全部完成：' + selectedIds.length + '/' + selectedIds.length);
                        operationRunning = false;
                        syncFinished = true;
                        $('#confirm_operation').prop('disabled', false).text('刷新');
                        $('#operation-result').removeClass('text-danger').addClass('text-success')
                            .text(navigationWarning ? '操作完成，但有商品未加入所选导航。' : '操作完成');
                        return;
                    }
                    var batch = selectedIds.slice(offset, offset + batchSize);
                    var end = offset + batch.length;
                    updateProgress(offset, '正在处理 ' + (offset + 1) + '-' + end + '/' + selectedIds.length);
                    $.ajax({
                        url: '{:shd_addon_url('Rainyun://AdminIndex/rbmoperateapi')}',
                        type: 'POST',
                        dataType: 'json',
                        data: {
                            id:batch,
                            region_names:JSON.stringify(regionNames),
                            nav_menu_id:navigationRequired ? clientMenuId : 0,
                            nav_item_id:navigationRequired ? ($navMenu.val() || '0') : '0'
                        }
                    }).done(function(response) {
                        if(!response || response.code !== 200) {
                            stopWithError((response && response.msg) || '服务器返回了无效结果', offset + 1, end);
                            return;
                        }
                        if((response.msg || '').indexOf('未添加前台导航') !== -1) navigationWarning = true;
                        updateProgress(end, '已完成 ' + end + '/' + selectedIds.length);
                        runBatch(end);
                    }).fail(function(xhr) {
                        stopWithError((xhr.responseJSON && xhr.responseJSON.msg) || xhr.statusText || '请求失败', offset + 1, end);
                    });
                }
                runBatch(0);
            }
            function renderUnknownRegions(regions) {
                var $container = $('#unknown-region-inputs').empty().show();
                $('<div class="alert alert-warning">').text('发现以下接口未识别的分区，请填写前台显示名称后继续同步。如果不认识，可以提交工单咨询。').appendTo($container);
                regions.forEach(function(region, index) {
                    var label = region.label || [region.region, region.line].filter(Boolean).join(' / ') || '未知分区';
                    var $group = $('<div class="form-group">');
                    $('<label>').text(label).appendTo($group);
                    $('<input type="text" class="form-control" maxlength="100">')
                        .attr('data-region-index', index).appendTo($group);
                    $container.append($group);
                });
            }
            function readRegionNames() {
                var names = [];
                for(var i = 0; i < unknownRegions.length; i++) {
                    var name = $('#unknown-region-inputs [data-region-index="' + i + '"]').val().trim();
                    if(!name) return null;
                    names.push({region:unknownRegions[i].region, line:unknownRegions[i].line, name:name});
                }
                return names;
            }

            $('#operate').on('show.bs.modal', function() {
                if(operationRunning) return;
                preflightDone = false;
                selectedIds = [];
                unknownRegions = [];
                regionNames = [];
                $('#unknown-region-inputs').empty().hide();
                $('#operation-progress').hide();
                $('#operation-result').removeClass('text-danger text-success').text('');
                syncFinished = false;
                $('#confirm_operation').prop('disabled', false).text('确定');
                navigationRequired = needsNavigation(getCheckedPlanIds());
                $('#navigation-option-group').toggle(navigationRequired);
                if(navigationRequired) loadNavigation();
                else $navMenu.val('');
            }).on('hide.bs.modal', function(event) {
                if(operationRunning) event.preventDefault();
            });

            $('#confirm_operation').click(function() {
                if(operationRunning) return;
                if(syncFinished) {
                    window.location.reload();
                    return;
                }
                if(navigationRequired && !navigationLoaded) loadNavigation();
                if(!validateNavigationSelection()) return;
                if(preflightDone) {
                    var names = readRegionNames();
                    if(names === null) {
                        $('#operation-result').removeClass('text-success').addClass('text-danger').text('请填写所有未识别分区的名称。');
                        return;
                    }
                    startSync(names);
                    return;
                }
                selectedIds = getCheckedPlanIds();
                if(selectedIds.length === 0) {
                    $('#operation-result').removeClass('text-success').addClass('text-danger').text('请先选择要操作的项目');
                    return;
                }
                navigationRequired = needsNavigation(selectedIds);
                $('#navigation-option-group').toggle(navigationRequired);
                if(navigationRequired && !navigationLoaded) loadNavigation();
                if(!validateNavigationSelection()) return;
                operationRunning = true;
                $('#confirm_operation').prop('disabled', true).text('检查分区...');
                $('#operation-progress').show();
                updateProgress(0, '正在检查所选套餐的分区...');
                $.ajax({
                    url: '{:shd_addon_url('Rainyun://AdminIndex/checkregionsapi')}',
                    type: 'POST',
                    dataType: 'json',
                    data: {id:selectedIds, type:'rbm'}
                }).done(function(response) {
                    if(!response || response.code !== 200 || !response.data || !Array.isArray(response.data.unknown_regions)) {
                        operationRunning = false;
                        $('#confirm_operation').prop('disabled', false).text('重新检查');
                        $('#operation-result').removeClass('text-success').addClass('text-danger')
                            .text((response && response.msg) || '分区检查失败或返回数据格式无效');
                        return;
                    }
                    unknownRegions = response.data.unknown_regions;
                    preflightDone = true;
                    if(unknownRegions.length) {
                        renderUnknownRegions(unknownRegions);
                        operationRunning = false;
                        $('#confirm_operation').prop('disabled', false).text('填写完成，开始同步');
                        $('#operation-progress').hide();
                    } else {
                        startSync([]);
                    }
                }).fail(function(xhr) {
                    operationRunning = false;
                    $('#confirm_operation').prop('disabled', false).text('重新检查');
                    $('#operation-result').removeClass('text-success').addClass('text-danger')
                        .text((xhr.responseJSON && xhr.responseJSON.msg) || xhr.statusText || '分区检查请求失败');
                });
            });
        });
    var this_products = {};
    function finishListLoading(error) {
        $('#list-loading').hide();
        if(error) $('#list-load-error').text(error).show();
    }
    $.ajax({  
        url: '{:shd_addon_url('Rainyun://AdminIndex/rbmlistproducts')}',  
        type: 'GET',  
        dataType: 'json',  
        success: function(response) {  
            if (!response || response.code !== 200 || !Array.isArray(response.data)) {
                finishListLoading((response && response.msg) || '读取已同步商品失败');
                return;
            }
            response.data.forEach(function(product) {
                var key = product.config_option2;
                this_products[key] = product;
            });
            $.ajax({  
                url: '{:shd_addon_url('Rainyun://AdminIndex/rbmlistapi')}',  
                type: 'GET',  
                dataType: 'json',
                success: function(response) {  
                    if (response && response.code === 200 && response.data && typeof response.data === 'object') {  
                        var data = response.data;  
                        var tableBody = $('#table-body');  
                        
                        tableBody.empty();  
                        
                        $.each(data, function(index, item) {  
                        if(item.is_selling){
                          var tr = $('<tr>');  
                            
                          var checkboxCell = $('<td class="checkbox">');  
                          var checkbox = $('<div class="custom-control custom-checkbox">');  
                          var input = $(`<input type="checkbox" class="custom-control-input row-checkbox" id="customCheck${item.id}">`);  
                          var label = $(`<label class="custom-control-label" for="customCheck${item.id}">&nbsp;</label>`);  
                          checkbox.append(input).append(label);  
                          checkboxCell.append(checkbox);  
                          tr.append(checkboxCell);  
                            
                          var idCell = $('<td class="center">').text(item.id);  
                          tr.append(idCell);  
                          
                          var regionCell = $('<td>').text(item.region);  
                          tr.append(regionCell);  
                            
                          var machineCell = $('<td>').text(item.machine);  
                          tr.append(machineCell);  
                            
                          var chineseCell = $('<td>').text(item.chinese);  
                          tr.append(chineseCell);  
                            
                          var available_stockCell = $('<td>').text(item.available_stock);  
                          tr.append(available_stockCell);  
                          
                          var isexist = false;
                          var actionCell = $('<td>');  
                          var GetBtn;
                          if(item.id in this_products){
                              GetBtn = $('<button type="button" class="btn btn-link green" data-toggle="modal" data-target="#operate"><i class="fas fa-sync"></i> 更新数据</button>');  
                              isexist = true;
                          }else{
                              GetBtn = $('<button type="button" class="btn btn-link blue" data-toggle="modal" data-target="#operate"><i class="fas fa-arrow-down"></i> 拉取数据</button>');  
                          }
                            GetBtn.click(function(){
                                var $row = $(this).closest('tr');
                                $row.find('.row-checkbox').prop('checked', true);
                                $row.siblings('tr').find('.row-checkbox').prop('checked', false);
                            });
                          actionCell.append(GetBtn);  
                          tr.append(actionCell);  
                          if(isexist){
                              var this_data = this_products[item.id];
                              
                              var id_Cell = $('<td>').text(this_data.id);
                              tr.append(id_Cell);
                              
                              var gid_Cell = $('<td>').text(this_data.gid);
                              tr.append(gid_Cell);
                              
                              var name_Cell = $('<td>').text(this_data.name);
                              tr.append(name_Cell);
                              
                              var qty_Cell = $('<td>').text(this_data.qty);
                              tr.append(qty_Cell);
                          }
                          tr.attr('data-imported', isexist ? '1' : '0');
                          tableBody.append(tr);  
                        }
                        });
                    } else {
                        finishListLoading((response && response.msg) || '雨云套餐数据格式无效');
                    }
                },
                error: function(xhr) {
                    finishListLoading((xhr.responseJSON && xhr.responseJSON.msg) || xhr.statusText || '读取雨云套餐失败');
                },
                complete: function() {
                    $('#list-loading').hide();
                }
            });
        },
        error: function(xhr) {
            finishListLoading((xhr.responseJSON && xhr.responseJSON.msg) || xhr.statusText || '读取已同步商品失败');
        },
    });
    </script>
  </section>
