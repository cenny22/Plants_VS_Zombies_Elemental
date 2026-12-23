#region CLEAN UP

if (variable_global_exists("plantas_escolhidas") && ds_exists(global.plantas_escolhidas, ds_type_list)) {
    ds_list_destroy(global.plantas_escolhidas);
}

#endregion
