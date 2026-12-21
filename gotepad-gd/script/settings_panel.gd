class_name SettingsPanel
extends Control

const kGotepadVersion: String = "test/0.1.26"
const kKatagoTestTimeoutMsec: int = 5000
const kKatagoBenchmarkVisits: int = 8
const kKatagoBenchmarkSecondsPerMove: float = 10.0
const kKatagoBenchmarkThreads: String = \
	"2,4,6,8,12,16,24,32,48,64,96,128"
const kStatusNeutralColor: Color = CafePalette.kSecondary
const kStatusValidColor: Color = CafePalette.kSuccess
const kStatusErrorColor: Color = CafePalette.kError
const kStatusCanceledColor: Color = CafePalette.kWarning
const kBenchmarkStateIdle: int = 0
const kBenchmarkStateRunning: int = 1
const kBenchmarkStateSucceeded: int = 2
const kBenchmarkStateFailed: int = 3
const kSettingsScrollScreenRatio: float = 2.0 / 3.0
const kSettingsScrollAnimationSeconds: float = 0.22
const kMobileSpinBoxLongPressSeconds: float = 0.5
const kMobileSpinBoxDragCancelDistance: float = 16.0
const kMobileSpinBoxButtonScale: float = 1.5
const kLanguageLocales: Array[String] = [
	"zh_CN",
	"ja",
	"ko",
	"en",
]
const kLanguageNativeNames: Array[String] = [
	"中文",
	"日本語",
	"한국어",
	"English",
]
const kMobileHiddenKatagoOptionNodeNames: Array[String] = [
	"KatagoExecutableLabel",
	"KatagoExecutableRow",
	"KatagoConfigLabel",
	"KatagoConfigRow",
]
const kKatagoOptionNodeNames: Array[String] = [
	"KatagoSeparator",
	"KatagoTitle",
	"KatagoExecutableLabel",
	"KatagoExecutableRow",
	"KatagoModelLabel",
	"KatagoModelRow",
	"KatagoConfigLabel",
	"KatagoConfigRow",
	"KatagoMaxVisitsRow",
	"KatagoGameAnalysisVisitsRow",
	"KatagoTerritoryVisitsRow",
	"KatagoReportIntervalRow",
	"KatagoAnalysisPvLengthRow",
	"KatagoExtraBoardCandidatesRow",
	"KatagoPrimaryCandidateOpacityRow",
	"KatagoExtraCandidateOpacityRow",
	"KatagoScoreLeadRow",
	"KatagoHoverPreview",
	"KatagoHoverIntervalRow",
	"KatagoTestRow",
	"KatagoStatus",
	"KatagoHumanSeparator",
	"KatagoHumanTitle",
	"KatagoHumanModelLabel",
	"KatagoHumanModelRow",
	"KatagoHumanMaxVisitsRow",
	"KatagoHumanResignSuggestion",
	"KatagoHumanTestRow",
	"KatagoHumanStatus",
]
const kBoardNames: Array[String] = [
	"浅色木纹",
	"深色木纹"
]
const kBoardPaths: Array[String] = [
	"res://assets/board/wood_light.jpg",
	"res://assets/board/wood_medium.jpg"
]
const kStoneNames: Array[String] = [
	"亮面棋子",
	"哑光棋子"
]
const kStoneBlackPaths: Array[String] = [
	"res://assets/stones/black.png",
	"res://assets/stones/black_matte.png"
]
const kStoneWhitePaths: Array[String] = [
	"res://assets/stones/white.png",
	"res://assets/stones/white_matte.png"
]

@onready var settings_button_: Button = $SettingsButton
@onready var settings_panel_: PanelContainer = $SettingsPanel
@onready var settings_scroll_: ScrollContainer = $SettingsPanel/Margin
@onready var version_label_: Label = \
	$SettingsPanel/Margin/Options/Version
@onready var language_option_: OptionButton = \
	$SettingsPanel/Margin/Options/LanguageOption
@onready var horizontal_safe_margin_: SpinBox = \
	$SettingsPanel/Margin/Options/HorizontalSafeMarginRow/Pixels
@onready var board_width_percentage_: SpinBox = \
	$SettingsPanel/Margin/Options/BoardWidthPercentageRow/Percentage
@onready var large_ui_: CheckBox = \
	$SettingsPanel/Margin/Options/LargeUiRow/Enabled
@onready var large_ui_multiplier_: SpinBox = \
	$SettingsPanel/Margin/Options/LargeUiRow/Multiplier
@onready var board_option_: OptionButton = \
	$SettingsPanel/Margin/Options/BoardOption
@onready var stone_option_: OptionButton = \
	$SettingsPanel/Margin/Options/StoneOption
@onready var one_move_: CheckBox = \
	$SettingsPanel/Margin/Options/MoveNumberOptions/OneMove
@onready var ten_moves_: CheckBox = \
	$SettingsPanel/Margin/Options/MoveNumberOptions/TenMoves
@onready var all_moves_: CheckBox = \
	$SettingsPanel/Margin/Options/MoveNumberOptions/AllMoves
@onready var custom_moves_: CheckBox = \
	$SettingsPanel/Margin/Options/CustomMoveNumberRow/CustomMoves
@onready var custom_move_count_: SpinBox = \
	$SettingsPanel/Margin/Options/CustomMoveNumberRow/CustomMoveCount
@onready var absolute_move_numbers_: CheckBox = \
	$SettingsPanel/Margin/Options/MoveNumberHeader/AbsoluteMoveNumbers
@onready var playback_interval_seconds_: SpinBox = \
	$SettingsPanel/Margin/Options/PlaybackIntervalRow/Seconds
@onready var stone_sound_volume_: HSlider = \
	$SettingsPanel/Margin/Options/StoneSoundVolumeRow/Volume
@onready var stone_sound_volume_value_: Label = \
	$SettingsPanel/Margin/Options/StoneSoundVolumeRow/Value
@onready var move_confirmation_: CheckBox = \
	$SettingsPanel/Margin/Options/MoveConfirmationRow/Enabled
@onready var move_confirmation_method_: OptionButton = \
	$SettingsPanel/Margin/Options/MoveConfirmationRow/Method
@onready var pptx_image_format_: OptionButton = \
	$SettingsPanel/Margin/Options/PptxImageFormatRow/Format
@onready var pptx_board_coordinates_: CheckBox = \
	$SettingsPanel/Margin/Options/PptxBoardCoordinates
@onready var katago_executable_path_: LineEdit = \
	$SettingsPanel/Margin/Options/KatagoExecutableRow/Path
@onready var katago_executable_browse_: Button = \
	$SettingsPanel/Margin/Options/KatagoExecutableRow/Browse
@onready var katago_model_path_: LineEdit = \
	$SettingsPanel/Margin/Options/KatagoModelRow/Path
@onready var katago_model_browse_: Button = \
	$SettingsPanel/Margin/Options/KatagoModelRow/Browse
@onready var katago_model_use_builtin_: Button = \
	$SettingsPanel/Margin/Options/KatagoModelRow/UseBuiltin
@onready var katago_analysis_config_path_: LineEdit = \
	$SettingsPanel/Margin/Options/KatagoConfigRow/Path
@onready var katago_analysis_config_browse_: Button = \
	$SettingsPanel/Margin/Options/KatagoConfigRow/Browse
@onready var katago_max_visits_: SpinBox = \
	$SettingsPanel/Margin/Options/KatagoMaxVisitsRow/Visits
@onready var katago_territory_visits_: SpinBox = \
	$SettingsPanel/Margin/Options/KatagoTerritoryVisitsRow/Visits
@onready var katago_report_interval_seconds_: SpinBox = \
	$SettingsPanel/Margin/Options/KatagoReportIntervalRow/Seconds
@onready var katago_hover_preview_: CheckBox = $SettingsPanel/Margin/Options/KatagoHoverPreview
@onready var katago_hover_interval_: SpinBox = $SettingsPanel/Margin/Options/KatagoHoverIntervalRow/Seconds
@onready var katago_analysis_pv_length_: SpinBox = \
	$SettingsPanel/Margin/Options/KatagoAnalysisPvLengthRow/Moves
@onready var katago_extra_board_candidates_: SpinBox = \
	$SettingsPanel/Margin/Options/KatagoExtraBoardCandidatesRow/Count
@onready var katago_primary_candidate_opacity_: SpinBox = \
	$SettingsPanel/Margin/Options/KatagoPrimaryCandidateOpacityRow/Percentage
@onready var katago_extra_candidate_opacity_: SpinBox = \
	$SettingsPanel/Margin/Options/KatagoExtraCandidateOpacityRow/Percentage
@onready var katago_show_score_lead_: CheckBox = \
	$SettingsPanel/Margin/Options/KatagoScoreLeadRow/ShowScoreLead
@onready var katago_show_score_lead_on_board_: CheckBox = \
	$SettingsPanel/Margin/Options/KatagoScoreLeadRow/ShowOnBoard
@onready var katago_game_analysis_visits_: SpinBox = \
	$SettingsPanel/Margin/Options/KatagoGameAnalysisVisitsRow/Visits
@onready var katago_test_button_: Button = \
	$SettingsPanel/Margin/Options/KatagoTestRow/Test
@onready var katago_benchmark_button_: Button = \
	$SettingsPanel/Margin/Options/KatagoTestRow/Benchmark
@onready var katago_status_: Label = \
	$SettingsPanel/Margin/Options/KatagoStatus
@onready var katago_human_model_path_: LineEdit = \
	$SettingsPanel/Margin/Options/KatagoHumanModelRow/Path
@onready var katago_human_model_browse_: Button = \
	$SettingsPanel/Margin/Options/KatagoHumanModelRow/Browse
@onready var katago_human_max_visits_: SpinBox = \
	$SettingsPanel/Margin/Options/KatagoHumanMaxVisitsRow/Visits
@onready var katago_human_resign_suggestion_: CheckBox = \
	$SettingsPanel/Margin/Options/KatagoHumanResignSuggestion
@onready var katago_human_benchmark_button_: Button = \
	$SettingsPanel/Margin/Options/KatagoHumanTestRow/Benchmark
@onready var katago_human_status_: Label = \
	$SettingsPanel/Margin/Options/KatagoHumanStatus
@onready var katago_executable_dialog_: FileDialog = \
	$KatagoExecutableDialog
@onready var katago_model_dialog_: FileDialog = $KatagoModelDialog
@onready var katago_human_model_dialog_: FileDialog = $KatagoHumanModelDialog
@onready var katago_config_dialog_: FileDialog = $KatagoConfigDialog
@onready var katago_benchmark_confirmation_: ConfirmationDialog = \
	$KatagoBenchmarkConfirmation
@onready var katago_human_benchmark_save_confirmation_: ConfirmationDialog = \
	$KatagoHumanBenchmarkSaveConfirmation
@onready var katago_human_benchmark_path_alert_: AcceptDialog = \
	$KatagoHumanBenchmarkPathAlert
@onready var katago_benchmark_window_: Window = $KatagoBenchmarkWindow
@onready var katago_benchmark_output_edit_: TextEdit = \
	$KatagoBenchmarkWindow/Panel/Margin/Content/Output
@onready var katago_benchmark_action_button_: Button = \
	$KatagoBenchmarkWindow/Panel/Margin/Content/Footer/Action
@onready var katago_benchmark_cancel_button_: Button = \
	$KatagoBenchmarkWindow/Panel/Margin/Content/Footer/Cancel
@onready var katago_benchmark_cancel_confirmation_: ConfirmationDialog = \
	$KatagoBenchmarkWindow/CancelConfirmation
@onready var katago_benchmark_apply_error_: AcceptDialog = \
	$KatagoBenchmarkWindow/ApplyError
@onready var error_label_: Label = \
	$SettingsPanel/Margin/Options/ErrorLabel
@onready var close_button_: Button = $CloseButton
@onready var action_bar_: VBoxContainer = \
	$ActionBar
@onready var confirm_button_: Button = \
	$ActionBar/ConfirmButton
@onready var restore_button_: Button = \
	$ActionBar/RestoreButton
@onready var cancel_button_: Button = \
	$ActionBar/CancelButton
@onready var scroll_button_bar_: VBoxContainer = $ScrollButtonBar
@onready var scroll_up_button_: Button = \
	$ScrollButtonBar/ScrollUpButton
@onready var scroll_down_button_: Button = \
	$ScrollButtonBar/ScrollDownButton

var opening_board_path_: String
var opening_language_: String
var opening_horizontal_safe_margin_: int
var opening_board_width_percentage_: int
var opening_large_ui_: bool
var opening_large_ui_multiplier_: float
var opening_black_path_: String
var opening_white_path_: String
var opening_move_number_mode_: int
var opening_move_number_count_: int
var opening_absolute_move_numbers_: bool
var opening_playback_interval_seconds_: float
var opening_stone_sound_volume_: int
var opening_move_confirmation_: bool
var opening_move_confirmation_method_: int
var opening_pptx_image_format_: int
var opening_pptx_board_coordinates_: bool
var opening_katago_executable_path_: String
var opening_katago_model_path_: String
var opening_katago_human_model_path_: String
var opening_katago_human_max_visits_: int
var opening_katago_human_resign_suggestion_: bool
var opening_katago_analysis_config_path_: String
var opening_katago_max_visits_: int
var opening_katago_territory_visits_: int
var opening_katago_report_interval_seconds_: float
var opening_katago_hover_preview_: bool
var opening_katago_hover_interval_: float
var opening_katago_analysis_pv_length_: int
var opening_katago_extra_board_candidates_: int
var opening_katago_primary_candidate_opacity_: int
var opening_katago_extra_candidate_opacity_: int
var opening_katago_show_score_lead_: bool
var opening_katago_show_score_lead_on_board_: bool
var opening_katago_game_analysis_visits_: int
var updating_options_: bool = false
var katago_test_process_: Dictionary = {}
var katago_test_output_: String = ""
var katago_test_started_msec_: int = 0
var katago_benchmark_process_: Dictionary = {}
var katago_embedded_benchmark_: KataGoEmbeddedBenchmark
var katago_benchmark_output_: String = ""
var katago_benchmark_state_: int = kBenchmarkStateIdle
var pending_katago_benchmark_threads_: int = 0
var pending_katago_benchmark_batch_size_: int = 0
var pending_katago_human_benchmark_threads_: int = 0
var pending_katago_human_benchmark_batch_size_: int = 0
var katago_benchmark_previous_analysis_config_path_: String = ""
var mobile_katago_benchmark_prepare_: Callable
var katago_benchmark_human_mode_: bool = false
var active_katago_file_dialog_: FileDialog
var ios_model_picker_: IOSModelPicker
var ios_model_source_path_: String = ""
var katago_model_importer_: KataGoAndroidModelImporter
var pending_imported_model_path_: String = ""
var pending_imported_human_model_path_: String = ""
var importing_human_model_: bool = false
var mobile_spinbox_press_token_: int = 0
var mobile_spinbox_touch_index_: int = -1
var mobile_spinbox_press_position_: Vector2 = Vector2.ZERO
var mobile_spinbox_line_edit_: LineEdit
var mobile_spinbox_: SpinBox
var configured_mobile_spinboxes_: Dictionary = {}
var settings_scroll_tween_: Tween
var katago_model_acceleration_help_: Window
var katago_model_acceleration_help_button_: Button
var katago_model_acceleration_help_text_: RichTextLabel
var katago_model_acceleration_help_close_: Button
var katago_o3_optimize_: CheckBox
var opening_katago_o3_optimize_: bool = false
var katago_o3_validation_button_: Button
var katago_o3_validation_mode_: bool = false
var katago_o3_profile_: CheckBox
var opening_katago_o3_profile_: bool = false
var settings_scroll_target_: float = 0.0


func _ready() -> void:
	configure_o3_profile_option_()
	populate_options_()
	refresh_localized_options_()
	configure_platform_option_visibility_()
	configure_mobile_spinbox_long_press_()
	settings_panel_.resized.connect(position_panel_left_buttons_)
	settings_scroll_.resized.connect(on_settings_scroll_resized_)
	settings_scroll_.get_v_scroll_bar().value_changed.connect(
		on_settings_scroll_changed_
	)
	settings_button_.pressed.connect(on_settings_pressed_)
	language_option_.item_selected.connect(on_language_selected_)
	horizontal_safe_margin_.value_changed.connect(
		on_katago_analysis_option_changed_
	)
	board_width_percentage_.value_changed.connect(
		on_katago_analysis_option_changed_
	)
	large_ui_.toggled.connect(on_katago_boolean_option_changed_)
	large_ui_multiplier_.value_changed.connect(
		on_katago_analysis_option_changed_
	)
	board_option_.item_selected.connect(on_option_selected_)
	stone_option_.item_selected.connect(on_option_selected_)
	one_move_.toggled.connect(on_move_number_option_toggled_)
	ten_moves_.toggled.connect(on_move_number_option_toggled_)
	all_moves_.toggled.connect(on_move_number_option_toggled_)
	custom_moves_.toggled.connect(on_move_number_option_toggled_)
	custom_move_count_.value_changed.connect(on_custom_move_count_changed_)
	absolute_move_numbers_.toggled.connect(on_absolute_move_numbers_toggled_)
	playback_interval_seconds_.value_changed.connect(
		on_playback_interval_changed_
	)
	stone_sound_volume_.value_changed.connect(on_stone_sound_volume_changed_)
	move_confirmation_.toggled.connect(on_move_confirmation_toggled_)
	move_confirmation_method_.item_selected.connect(on_option_selected_)
	pptx_image_format_.item_selected.connect(on_option_selected_)
	pptx_board_coordinates_.toggled.connect(on_katago_boolean_option_changed_)
	katago_executable_path_.text_changed.connect(on_katago_path_changed_)
	katago_model_path_.text_changed.connect(on_katago_path_changed_)
	katago_human_model_path_.text_changed.connect(
		on_katago_human_path_changed_
	)
	katago_human_max_visits_.value_changed.connect(
		on_katago_human_max_visits_changed_
	)
	katago_human_resign_suggestion_.toggled.connect(
		on_katago_boolean_option_changed_
	)
	katago_analysis_config_path_.text_changed.connect(on_katago_path_changed_)
	katago_max_visits_.value_changed.connect(on_katago_max_visits_changed_)
	katago_territory_visits_.value_changed.connect(
		on_katago_analysis_option_changed_
	)
	katago_report_interval_seconds_.value_changed.connect(
		on_katago_analysis_option_changed_
	)
	katago_hover_preview_.toggled.connect(on_katago_boolean_option_changed_)
	katago_hover_interval_.value_changed.connect(on_katago_analysis_option_changed_)
	katago_analysis_pv_length_.value_changed.connect(
		on_katago_analysis_option_changed_
	)
	katago_extra_board_candidates_.value_changed.connect(
		on_katago_analysis_option_changed_
	)
	katago_primary_candidate_opacity_.value_changed.connect(
		on_katago_analysis_option_changed_
	)
	katago_extra_candidate_opacity_.value_changed.connect(
		on_katago_analysis_option_changed_
	)
	katago_show_score_lead_.toggled.connect(on_katago_show_score_lead_toggled_)
	katago_show_score_lead_on_board_.toggled.connect(
		on_katago_boolean_option_changed_
	)
	katago_game_analysis_visits_.value_changed.connect(
		on_katago_analysis_option_changed_
	)
	katago_executable_browse_.pressed.connect(
		on_katago_executable_browse_pressed_
	)
	katago_model_browse_.pressed.connect(on_katago_model_browse_pressed_)
	katago_human_model_browse_.pressed.connect(
		on_katago_human_model_browse_pressed_
	)
	katago_model_use_builtin_.pressed.connect(
		on_katago_model_use_builtin_pressed_
	)
	katago_analysis_config_browse_.pressed.connect(
		on_katago_config_browse_pressed_
	)
	katago_executable_dialog_.file_selected.connect(
		on_katago_executable_selected_
	)
	katago_model_dialog_.file_selected.connect(on_katago_model_selected_)
	katago_human_model_dialog_.file_selected.connect(
		on_katago_human_model_selected_
	)
	katago_config_dialog_.file_selected.connect(on_katago_config_selected_)
	katago_executable_dialog_.canceled.connect(on_katago_file_dialog_canceled_)
	katago_model_dialog_.canceled.connect(on_katago_file_dialog_canceled_)
	katago_human_model_dialog_.canceled.connect(on_katago_file_dialog_canceled_)
	katago_config_dialog_.canceled.connect(on_katago_file_dialog_canceled_)
	katago_test_button_.pressed.connect(on_katago_test_pressed_)
	katago_benchmark_button_.pressed.connect(on_katago_benchmark_pressed_)
	katago_human_benchmark_button_.pressed.connect(
		on_katago_human_benchmark_pressed_
	)
	katago_benchmark_confirmation_.confirmed.connect(start_katago_benchmark_)
	katago_human_benchmark_save_confirmation_.confirmed.connect(
		on_katago_human_benchmark_save_confirmed_
	)
	katago_benchmark_action_button_.pressed.connect(
		on_katago_benchmark_action_pressed_
	)
	katago_benchmark_cancel_button_.pressed.connect(
		on_katago_benchmark_cancel_pressed_
	)
	katago_benchmark_window_.close_requested.connect(
		on_katago_benchmark_window_close_requested_
	)
	katago_benchmark_cancel_confirmation_.confirmed.connect(
		on_katago_benchmark_cancel_confirmed_
	)
	close_button_.pressed.connect(on_cancel_pressed_)
	confirm_button_.pressed.connect(on_confirm_pressed_)
	restore_button_.pressed.connect(on_restore_pressed_)
	cancel_button_.pressed.connect(on_cancel_pressed_)
	scroll_up_button_.pressed.connect(on_scroll_settings_pressed_.bind(-1))
	scroll_down_button_.pressed.connect(on_scroll_settings_pressed_.bind(1))
	settings_panel_.hide()
	katago_model_use_builtin_.visible = OS.get_name() in ["Android", "iOS"]
	close_button_.hide()
	action_bar_.hide()
	scroll_button_bar_.hide()
	error_label_.hide()
	katago_benchmark_window_.hide()
	set_process(false)
	call_deferred(&"position_panel_left_buttons_")


func configure_mobile_spinbox_long_press_() -> void:
	if not OS.has_feature("mobile"):
		return
	for node: Node in settings_panel_.find_children("*", "SpinBox", true, false):
		var spin_box: SpinBox = node as SpinBox
		configure_mobile_spinbox(spin_box)


func configure_mobile_spinbox(spin_box: SpinBox) -> void:
	if not OS.has_feature("mobile") or spin_box == null:
		return
	var instance_id: int = spin_box.get_instance_id()
	if configured_mobile_spinboxes_.has(instance_id):
		return
	configured_mobile_spinboxes_[instance_id] = true
	configure_mobile_spinbox_buttons_(spin_box)
	var line_edit: LineEdit = spin_box.get_line_edit()
	line_edit.virtual_keyboard_show_on_focus = false
	line_edit.virtual_keyboard_enabled = false
	line_edit.focus_exited.connect(reset_mobile_spinbox_editing_.bind(line_edit))
	line_edit.editing_toggled.connect(on_mobile_spinbox_editing_toggled_.bind(line_edit))
	line_edit.gui_input.connect(
		on_mobile_spinbox_gui_input_.bind(spin_box, line_edit)
	)


func reset_mobile_spinbox(spin_box: SpinBox) -> void:
	if not OS.has_feature("mobile") or spin_box == null:
		return
	var line_edit: LineEdit = spin_box.get_line_edit()
	line_edit.unedit()
	line_edit.release_focus()
	reset_mobile_spinbox_editing_(line_edit)


func configure_mobile_spinbox_buttons_(spin_box: SpinBox) -> void:
	var icons: Dictionary = {}
	var button_width: int = maxi(spin_box.get_theme_constant(&"buttons_width"), 0)
	for icon_name: StringName in [
		&"up", &"up_hover", &"up_pressed", &"up_disabled",
		&"down", &"down_hover", &"down_pressed", &"down_disabled", &"updown"
	]:
		var texture: Texture2D = spin_box.get_theme_icon(icon_name)
		if texture == null or texture.get_width() <= 0 or texture.get_height() <= 0:
			continue
		icons[icon_name] = texture
		button_width = maxi(button_width, texture.get_width())
	spin_box.add_theme_constant_override(
		&"buttons_width", ceili(float(button_width) * kMobileSpinBoxButtonScale)
	)
	# Keep the original textures so repeated layout changes never compound scaling.
	var update_icons: Callable = update_mobile_spinbox_icons_.bind(spin_box, icons)
	spin_box.resized.connect(update_icons)
	update_icons.call_deferred()


func update_mobile_spinbox_icons_(spin_box: SpinBox, icons: Dictionary) -> void:
	var separation: float = float(
		spin_box.get_theme_constant(&"buttons_vertical_separation")
	)
	var button_height: float = floorf((spin_box.size.y - separation) * 0.5)
	for icon_name: StringName in icons:
		var original: Texture2D = icons[icon_name]
		var available_height: float = spin_box.size.y - 4.0 \
			if icon_name == &"updown" else button_height - 4.0
		var icon_scale: float = minf(
			kMobileSpinBoxButtonScale,
			maxf(available_height, 1.0) / float(original.get_height())
		)
		var image: Image = original.get_image()
		if image == null or image.is_empty():
			continue
		image = image.duplicate() as Image
		image.resize(
			maxi(roundi(float(original.get_width()) * icon_scale), 1),
			maxi(roundi(float(original.get_height()) * icon_scale), 1),
			Image.INTERPOLATE_LANCZOS
		)
		spin_box.add_theme_icon_override(icon_name, ImageTexture.create_from_image(image))


func on_mobile_spinbox_gui_input_(
	event: InputEvent, spin_box: SpinBox, line_edit: LineEdit
) -> void:
	if MobileTextEditLongPressController.is_physical_mouse_edit_click(event):
		activate_mobile_spinbox_physical_edit_(spin_box, line_edit)
		return
	if event is InputEventScreenTouch:
		var touch: InputEventScreenTouch = event as InputEventScreenTouch
		if touch.pressed and not touch.canceled:
			begin_mobile_spinbox_long_press_(
				spin_box, line_edit, touch.index, touch.position
			)
		elif touch.index == mobile_spinbox_touch_index_:
			cancel_mobile_spinbox_long_press_()
	elif event is InputEventScreenDrag:
		var drag: InputEventScreenDrag = event as InputEventScreenDrag
		if drag.index == mobile_spinbox_touch_index_ \
				and drag.position.distance_to(mobile_spinbox_press_position_) \
				> kMobileSpinBoxDragCancelDistance:
			cancel_mobile_spinbox_long_press_()


func edit_mobile_spinbox_after_focus_navigation_(previous_focus: Control) -> void:
	var line_edit: LineEdit = get_viewport().gui_get_focus_owner() as LineEdit
	if line_edit == null or line_edit == previous_focus:
		return
	var spin_box: SpinBox = line_edit.get_parent() as SpinBox
	if spin_box != null and configured_mobile_spinboxes_.has(spin_box.get_instance_id()):
		activate_mobile_spinbox_physical_edit_(spin_box, line_edit)


func activate_mobile_spinbox_physical_edit_(spin_box: SpinBox, line_edit: LineEdit) -> void:
	if spin_box.editable:
		cancel_mobile_spinbox_long_press_()
		line_edit.grab_focus()
		line_edit.edit()
		MobileTextEditLongPressController.begin_physical_ime(line_edit)


func _input(event: InputEvent) -> void:
	if MobileTextEditLongPressController.is_keyboard_focus_navigation(event):
		call_deferred(
			&"edit_mobile_spinbox_after_focus_navigation_", get_viewport().gui_get_focus_owner()
		)
	if settings_scroll_tween_ != null \
			and should_cancel_settings_scroll_tween_(event):
		cancel_settings_scroll_tween_()
	# Observe releases even when a ScrollContainer takes over the gesture.
	if not OS.has_feature("mobile") or mobile_spinbox_touch_index_ < 0:
		return
	if event is InputEventScreenTouch:
		var touch: InputEventScreenTouch = event as InputEventScreenTouch
		if touch.index == mobile_spinbox_touch_index_:
			if not touch.pressed or touch.canceled:
				cancel_mobile_spinbox_long_press_()
		elif touch.pressed:
			cancel_mobile_spinbox_long_press_()
	elif event is InputEventScreenDrag:
		var drag: InputEventScreenDrag = event as InputEventScreenDrag
		if drag.index != mobile_spinbox_touch_index_ or mobile_spinbox_line_edit_ == null:
			return
		var local_position: Vector2 = mobile_spinbox_line_edit_.get_global_transform_with_canvas().affine_inverse() * drag.position
		if not Rect2(Vector2.ZERO, mobile_spinbox_line_edit_.size).has_point(local_position) \
				or local_position.distance_to(mobile_spinbox_press_position_) > kMobileSpinBoxDragCancelDistance:
			cancel_mobile_spinbox_long_press_()


func reset_mobile_spinbox_editing_(line_edit: LineEdit) -> void:
	MobileTextEditLongPressController.end_physical_ime(line_edit)
	line_edit.virtual_keyboard_enabled = false
	if mobile_spinbox_line_edit_ == line_edit:
		cancel_mobile_spinbox_long_press_()


func on_mobile_spinbox_editing_toggled_(editing: bool, line_edit: LineEdit) -> void:
	if not editing:
		reset_mobile_spinbox_editing_(line_edit)


func begin_mobile_spinbox_long_press_(
	spin_box: SpinBox,
	line_edit: LineEdit,
	touch_index: int,
	position: Vector2
) -> void:
	if not spin_box.editable or line_edit.virtual_keyboard_enabled:
		return
	mobile_spinbox_press_token_ += 1
	var token: int = mobile_spinbox_press_token_
	mobile_spinbox_touch_index_ = touch_index
	mobile_spinbox_press_position_ = position
	mobile_spinbox_line_edit_ = line_edit
	mobile_spinbox_ = spin_box
	get_tree().create_timer(kMobileSpinBoxLongPressSeconds).timeout.connect(
		on_mobile_spinbox_long_press_timeout_.bind(token, spin_box, line_edit),
		CONNECT_ONE_SHOT
	)


func cancel_mobile_spinbox_long_press_() -> void:
	mobile_spinbox_press_token_ += 1
	mobile_spinbox_touch_index_ = -1
	mobile_spinbox_line_edit_ = null
	mobile_spinbox_ = null


func on_mobile_spinbox_long_press_timeout_(
	token: int, spin_box: SpinBox, line_edit: LineEdit
) -> void:
	if token != mobile_spinbox_press_token_ \
			or spin_box != mobile_spinbox_ \
			or line_edit != mobile_spinbox_line_edit_ \
			or not spin_box.editable \
			or not line_edit.is_visible_in_tree():
		return
	mobile_spinbox_touch_index_ = -1
	mobile_spinbox_line_edit_ = null
	mobile_spinbox_ = null
	# Focus alone cannot gate the keyboard: LineEdit also opens it on mouse release.
	# Leave the native keyboard disabled until this explicit editing session.
	line_edit.unedit()
	line_edit.grab_focus()
	line_edit.unedit()
	line_edit.virtual_keyboard_enabled = true
	line_edit.edit()
	line_edit.select_all()
	MobileTextEditLongPressController.begin_android_ime(line_edit, true)


func configure_platform_option_visibility_() -> void:
	if not OS.has_feature("mobile"):
		return
	var options: VBoxContainer = $SettingsPanel/Margin/Options
	var hidden_node_names: Array[String] = kMobileHiddenKatagoOptionNodeNames \
		if OS.get_name() in ["Android", "iOS"] else kKatagoOptionNodeNames
	for node_name: String in hidden_node_names:
		var option_node: CanvasItem = options.get_node_or_null(node_name) \
			as CanvasItem
		if option_node != null:
			option_node.hide()
	if OS.get_name() in ["Android", "iOS"]:
		katago_model_path_.editable = false
		katago_human_model_path_.editable = false
		katago_test_button_.hide()



func populate_options_() -> void:
	for index in range(kLanguageLocales.size()):
		language_option_.add_item(kLanguageNativeNames[index])
		language_option_.set_item_metadata(index, kLanguageLocales[index])


func refresh_localized_options_() -> void:
	if not is_node_ready():
		return
	version_label_.text = tr("Gotepad 版本 %s") % kGotepadVersion
	custom_move_count_.suffix = " %s" % tr("手")
	playback_interval_seconds_.suffix = " %s" % tr("秒")
	katago_report_interval_seconds_.suffix = " %s" % tr("秒")
	katago_analysis_pv_length_.suffix = " %s" % tr("手")
	katago_executable_dialog_.filters = PackedStringArray([
		"*.exe ; %s" % tr("Windows 可执行文件"),
		"* ; %s" % tr("所有文件"),
	])
	katago_model_dialog_.filters = PackedStringArray([
		"*.bin.gz,*.txt.gz ; %s ; application/gzip,application/octet-stream" \
			% tr("KataGo 神经网络模型"),
	])
	katago_human_model_dialog_.filters = PackedStringArray([
		"*.bin.gz,*.txt.gz ; %s ; application/gzip,application/octet-stream" \
			% tr("KataGo Human SL 模型"),
	])
	katago_model_use_builtin_.text = tr("内置")
	katago_model_acceleration_help_button_.tooltip_text = tr("特定模型加速说明")
	katago_o3_optimize_.text = tr("特定模型加速")
	katago_o3_optimize_.tooltip_text = tr("保存后用于分析和自动性能检测；关闭可恢复原实现。")
	update_model_acceleration_help_text_()
	katago_o3_validation_button_.text = tr("数值验证")
	katago_o3_validation_button_.tooltip_text = tr("使用已保存模型自动比较新旧内核，不修改性能设置。")
	katago_o3_profile_.text = tr("性能诊断（影响速度）")
	katago_o3_profile_.tooltip_text = tr("记录分析耗时，自动性能检测不受此开关影响。")
	katago_model_path_.placeholder_text = tr("使用内置模型") \
		if OS.get_name() in ["Android", "iOS"] else tr("请选择 .bin.gz 模型")
	katago_human_model_path_.placeholder_text = \
		tr("请选择 Human SL .bin.gz 模型")
	katago_config_dialog_.filters = PackedStringArray([
		"*.cfg ; %s" % tr("KataGo 配置文件"),
	])
	var board_index: int = maxi(board_option_.selected, 0)
	var stone_index: int = maxi(stone_option_.selected, 0)
	var confirmation_method: int = maxi(move_confirmation_method_.selected, 0)
	var format_index: int = maxi(pptx_image_format_.selected, 0)
	updating_options_ = true
	board_option_.clear()
	for board_name: String in kBoardNames:
		board_option_.add_item(tr(board_name))
	stone_option_.clear()
	for stone_name: String in kStoneNames:
		stone_option_.add_item(tr(stone_name))
	move_confirmation_method_.clear()
	move_confirmation_method_.add_item(tr("图标确认"))
	move_confirmation_method_.add_item(tr("二次点击"))
	pptx_image_format_.clear()
	pptx_image_format_.add_item(tr("SVG (矢量)"))
	pptx_image_format_.add_item(tr("PNG (兼容)"))
	board_option_.select(clampi(board_index, 0, kBoardNames.size() - 1))
	stone_option_.select(clampi(stone_index, 0, kStoneNames.size() - 1))
	move_confirmation_method_.select(clampi(confirmation_method, 0, 1))
	pptx_image_format_.select(clampi(format_index, 0, 1))
	updating_options_ = false
	set_katago_benchmark_window_state_(katago_benchmark_state_)


func _notification(what: int) -> void:
	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		refresh_localized_options_()
		call_deferred(&"position_panel_left_buttons_")
	elif what == NOTIFICATION_RESIZED and is_node_ready():
		call_deferred(&"position_panel_left_buttons_")


func position_panel_left_buttons_() -> void:
	if not is_node_ready():
		return
	var close_size: Vector2 = close_button_.size
	var action_button_spacing: float = float(
		action_bar_.get_theme_constant(&"separation")
	)
	var panel_style: StyleBox = settings_panel_.get_theme_stylebox(&"panel")
	var left_gutter_width: float = panel_style.get_content_margin(SIDE_LEFT)
	var target_x: float = roundf(
		settings_panel_.position.x
		+ maxf((left_gutter_width - close_size.x) * 0.5, 0.0)
	)
	close_button_.position.x = target_x
	action_bar_.position.x = target_x
	action_bar_.position.y = roundf(
		close_button_.position.y + close_size.y + action_button_spacing
	)
	scroll_button_bar_.position.x = target_x
	confirm_button_.custom_minimum_size = close_size
	restore_button_.custom_minimum_size = close_size
	cancel_button_.custom_minimum_size = close_size
	action_bar_.size.x = close_size.x
	scroll_up_button_.custom_minimum_size = close_size
	scroll_down_button_.custom_minimum_size = close_size
	var separation: float = float(
		scroll_button_bar_.get_theme_constant(&"separation")
	)
	scroll_button_bar_.size = Vector2(
		close_size.x, close_size.y * 2.0 + separation
	)
	var panel_top_gap: float = close_button_.position.y - settings_panel_.position.y
	scroll_button_bar_.position.y = roundf(
		settings_panel_.position.y + settings_panel_.size.y
		- panel_top_gap - scroll_button_bar_.size.y
	)


func on_scroll_settings_pressed_(direction: int) -> void:
	var scroll_bar: VScrollBar = settings_scroll_.get_v_scroll_bar()
	var distance: float = maxf(
		settings_scroll_.size.y * kSettingsScrollScreenRatio, 1.0
	)
	var base: float = settings_scroll_target_ \
		if settings_scroll_tween_ != null else scroll_bar.value
	settings_scroll_target_ = clampf(
		base + float(direction) * distance,
		0.0,
		float(maximum_settings_scroll_())
	)
	if settings_scroll_tween_ != null:
		settings_scroll_tween_.kill()
	if is_equal_approx(scroll_bar.value, settings_scroll_target_):
		settings_scroll_tween_ = null
		update_scroll_buttons_()
		return
	settings_scroll_tween_ = create_tween()
	settings_scroll_tween_.set_trans(Tween.TRANS_CUBIC)
	settings_scroll_tween_.set_ease(Tween.EASE_OUT)
	settings_scroll_tween_.tween_property(
		scroll_bar,
		^"value",
		settings_scroll_target_,
		kSettingsScrollAnimationSeconds
	)
	settings_scroll_tween_.finished.connect(on_settings_scroll_tween_finished_)


func configure_o3_profile_option_() -> void:
	katago_o3_optimize_ = CheckBox.new()
	katago_o3_profile_ = CheckBox.new()
	katago_o3_validation_button_ = Button.new()
	katago_o3_validation_button_.text = tr("数值验证")
	katago_o3_validation_button_.tooltip_text = tr("使用已保存模型自动比较新旧内核，不修改性能设置。")
	katago_o3_validation_button_.pressed.connect(on_o3_validation_pressed_)
	katago_o3_optimize_.text = tr("特定模型加速")
	katago_o3_optimize_.tooltip_text = tr("保存后用于分析和自动性能检测；关闭可恢复原实现。")
	katago_o3_profile_.text = tr("性能诊断（影响速度）")
	katago_o3_profile_.tooltip_text = tr("记录分析耗时，自动性能检测不受此开关影响。")
	var options: Node = katago_status_.get_parent()
	var acceleration_row: HBoxContainer = HBoxContainer.new()
	options.add_child(acceleration_row)
	options.move_child(acceleration_row, katago_status_.get_index())
	acceleration_row.add_child(katago_o3_optimize_)
	katago_model_acceleration_help_button_ = Button.new()
	katago_model_acceleration_help_button_.text = "?"
	katago_model_acceleration_help_button_.custom_minimum_size = \
		Vector2(36.0, 36.0)
	katago_model_acceleration_help_button_.tooltip_text = tr("特定模型加速说明")
	katago_model_acceleration_help_button_.pressed.connect(show_model_acceleration_help_)
	acceleration_row.add_child(katago_model_acceleration_help_button_)
	acceleration_row.add_child(katago_o3_validation_button_)
	options.add_child(katago_o3_profile_)
	options.move_child(katago_o3_profile_, katago_status_.get_index())
	acceleration_row.visible = OS.get_name() == "Android"
	katago_o3_profile_.visible = OS.get_name() == "Android"
	katago_o3_validation_button_.visible = OS.get_name() == "Android"
	katago_o3_profile_.toggled.connect(on_katago_boolean_option_changed_)
	katago_o3_optimize_.toggled.connect(on_katago_boolean_option_changed_)


func show_model_acceleration_help_() -> void:
	if katago_model_acceleration_help_ == null:
		configure_model_acceleration_help_()
		update_model_acceleration_help_text_()
	katago_model_acceleration_help_.popup_centered_ratio(0.8)


func configure_model_acceleration_help_() -> void:
	katago_model_acceleration_help_ = Window.new()
	katago_model_acceleration_help_.exclusive = true
	katago_model_acceleration_help_.transient = true
	katago_model_acceleration_help_.unresizable = true
	katago_model_acceleration_help_.close_requested.connect(
		katago_model_acceleration_help_.hide
	)
	add_child(katago_model_acceleration_help_)

	var background: Panel = Panel.new()
	background.theme_type_variation = &"CafeDialogPanel"
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	katago_model_acceleration_help_.add_child(background)

	var margin: MarginContainer = MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for side: StringName in [
		&"margin_left", &"margin_top", &"margin_right", &"margin_bottom"
	]:
		margin.add_theme_constant_override(side, 20)
	katago_model_acceleration_help_.add_child(margin)

	var content: VBoxContainer = VBoxContainer.new()
	content.add_theme_constant_override(&"separation", 12)
	margin.add_child(content)
	katago_model_acceleration_help_text_ = RichTextLabel.new()
	katago_model_acceleration_help_text_.fit_content = false
	katago_model_acceleration_help_text_.scroll_active = true
	katago_model_acceleration_help_text_.autowrap_mode = \
		TextServer.AUTOWRAP_WORD_SMART
	katago_model_acceleration_help_text_.size_flags_horizontal = \
		Control.SIZE_EXPAND_FILL
	katago_model_acceleration_help_text_.size_flags_vertical = \
		Control.SIZE_EXPAND_FILL
	content.add_child(katago_model_acceleration_help_text_)

	var action_row: HBoxContainer = HBoxContainer.new()
	action_row.alignment = BoxContainer.ALIGNMENT_END
	content.add_child(action_row)
	katago_model_acceleration_help_close_ = Button.new()
	katago_model_acceleration_help_close_.theme_type_variation = &"CafePrimaryButton"
	katago_model_acceleration_help_close_.custom_minimum_size = \
		Vector2(112.0, 44.0)
	katago_model_acceleration_help_close_.pressed.connect(
		katago_model_acceleration_help_.hide
	)
	action_row.add_child(katago_model_acceleration_help_close_)


func update_model_acceleration_help_text_() -> void:
	if katago_model_acceleration_help_ == null:
		return
	katago_model_acceleration_help_.title = tr("特定模型加速说明")
	katago_model_acceleration_help_close_.text = tr("确定")
	katago_model_acceleration_help_text_.text = tr(
		"这是 Android OpenCL 后端的实验功能。早期版本在玄戒 O3 上对 tf2-b10c384 和 b18c384nbt 做过提速和数值对照；当前已扩展为按实际网络结构识别，不保证所有模型和设备都能提速。"
	) + "\n\n" + tr(
		"请分别取消和勾选“特定模型加速”，每次用绿色 ✓ 保存后运行自动性能检测。保持相同模型及相近设备温度，对比两次数据判断是否提速；新设备还建议运行数值验证。此说明会随支持模型和平台的增加更新。"
	)


func on_settings_scroll_tween_finished_() -> void:
	settings_scroll_tween_ = null
	settings_scroll_target_ = settings_scroll_.get_v_scroll_bar().value
	update_scroll_buttons_()


func cancel_settings_scroll_tween_() -> void:
	if settings_scroll_tween_ != null:
		settings_scroll_tween_.kill()
		settings_scroll_tween_ = null
	settings_scroll_target_ = settings_scroll_.get_v_scroll_bar().value


func should_cancel_settings_scroll_tween_(event: InputEvent) -> bool:
	if event is InputEventScreenDrag or event is InputEventPanGesture:
		return true
	if event is InputEventScreenTouch:
		return not scroll_button_at_((event as InputEventScreenTouch).position)
	if event is InputEventMouseButton:
		return not scroll_button_at_((event as InputEventMouseButton).position)
	return event is InputEventKey and (event as InputEventKey).pressed


func scroll_button_at_(position: Vector2) -> bool:
	return scroll_up_button_.get_global_rect().has_point(position) \
		or scroll_down_button_.get_global_rect().has_point(position)


func on_settings_scroll_resized_() -> void:
	cancel_settings_scroll_tween_()
	update_scroll_buttons_()


func on_settings_scroll_changed_(_value: float) -> void:
	update_scroll_buttons_()


func maximum_settings_scroll_() -> int:
	var scroll_bar: VScrollBar = settings_scroll_.get_v_scroll_bar()
	return maxi(roundi(scroll_bar.max_value - scroll_bar.page), 0)


func update_scroll_buttons_() -> void:
	if not is_node_ready():
		return
	var position: int = settings_scroll_.scroll_vertical
	var maximum: int = maximum_settings_scroll_()
	scroll_up_button_.disabled = position <= 0
	scroll_down_button_.disabled = position >= maximum


func on_settings_pressed_() -> void:
	if settings_panel_.visible:
		close_panel_()
	else:
		open_panel_()


func toggle_panel() -> void:
	on_settings_pressed_()


func open_panel_() -> void:
	cleanup_pending_imported_model_()
	cleanup_pending_imported_human_model_()
	pending_katago_benchmark_threads_ = 0
	pending_katago_benchmark_batch_size_ = 0
	pending_katago_human_benchmark_threads_ = 0
	pending_katago_human_benchmark_batch_size_ = 0
	opening_language_ = SettingsStore.get_language()
	opening_horizontal_safe_margin_ = SettingsStore.get_horizontal_safe_margin()
	opening_board_width_percentage_ = \
		SettingsStore.get_board_width_percentage()
	opening_large_ui_ = SettingsStore.get_large_ui_enabled()
	opening_large_ui_multiplier_ = SettingsStore.get_large_ui_multiplier()
	opening_board_path_ = SettingsStore.get_board_texture_path()
	opening_black_path_ = SettingsStore.get_black_stone_texture_path()
	opening_white_path_ = SettingsStore.get_white_stone_texture_path()
	opening_move_number_mode_ = SettingsStore.get_move_number_mode()
	opening_move_number_count_ = SettingsStore.get_move_number_count()
	opening_absolute_move_numbers_ = \
		SettingsStore.get_absolute_move_numbers()
	opening_playback_interval_seconds_ = \
		SettingsStore.get_playback_interval_seconds()
	opening_stone_sound_volume_ = SettingsStore.get_stone_sound_volume()
	opening_move_confirmation_ = \
		SettingsStore.get_move_confirmation_enabled()
	opening_move_confirmation_method_ = \
		SettingsStore.get_move_confirmation_method()
	opening_pptx_image_format_ = SettingsStore.get_pptx_image_format()
	opening_pptx_board_coordinates_ = \
		SettingsStore.get_pptx_board_coordinates()
	opening_katago_executable_path_ = \
		SettingsStore.get_katago_executable_path()
	opening_katago_model_path_ = SettingsStore.get_katago_model_path()
	opening_katago_human_model_path_ = \
		SettingsStore.get_katago_human_model_path()
	opening_katago_human_max_visits_ = \
		SettingsStore.get_katago_human_max_visits()
	opening_katago_human_resign_suggestion_ = \
		SettingsStore.get_katago_human_resign_suggestion()
	opening_katago_analysis_config_path_ = \
		SettingsStore.get_katago_analysis_config_path()
	opening_katago_o3_optimize_ = SettingsStore.get_katago_o3_optimize()
	opening_katago_o3_profile_ = SettingsStore.get_katago_o3_profile()
	opening_katago_max_visits_ = SettingsStore.get_katago_max_visits()
	opening_katago_territory_visits_ = \
		SettingsStore.get_katago_territory_visits()
	opening_katago_report_interval_seconds_ = \
		SettingsStore.get_katago_report_interval_seconds()
	opening_katago_hover_preview_ = SettingsStore.get_katago_hover_preview()
	opening_katago_hover_interval_ = SettingsStore.get_katago_hover_interval()
	opening_katago_analysis_pv_length_ = \
		SettingsStore.get_katago_analysis_pv_length()
	opening_katago_extra_board_candidates_ = \
		SettingsStore.get_katago_extra_board_candidates()
	opening_katago_primary_candidate_opacity_ = \
		SettingsStore.get_katago_primary_candidate_opacity()
	opening_katago_extra_candidate_opacity_ = \
		SettingsStore.get_katago_extra_candidate_opacity()
	opening_katago_show_score_lead_ = \
		SettingsStore.get_katago_show_score_lead()
	opening_katago_show_score_lead_on_board_ = \
		SettingsStore.get_katago_show_score_lead_on_board()
	opening_katago_game_analysis_visits_ = \
		SettingsStore.get_katago_game_analysis_visits()
	var local_katago_available: bool = not OS.has_feature("mobile")
	var executable_path_invalid: bool = local_katago_available \
		and not opening_katago_executable_path_.is_empty() \
		and not SettingsStore.is_katago_executable_path_valid(
			opening_katago_executable_path_
		)
	var model_path_invalid: bool = \
		not opening_katago_model_path_.is_empty() \
		and not SettingsStore.is_katago_model_path_valid(
			opening_katago_model_path_
		)
	var human_model_path_invalid: bool = \
		not opening_katago_human_model_path_.is_empty() \
		and not SettingsStore.is_katago_model_path_valid(
			opening_katago_human_model_path_
		)
	var config_path_invalid: bool = local_katago_available \
		and not SettingsStore.is_katago_analysis_config_path_valid(
			opening_katago_analysis_config_path_
		)
	updating_options_ = true
	select_language_(opening_language_)
	horizontal_safe_margin_.set_value_no_signal(
		opening_horizontal_safe_margin_
	)
	board_width_percentage_.set_value_no_signal(
		opening_board_width_percentage_
	)
	large_ui_.set_pressed_no_signal(opening_large_ui_)
	large_ui_multiplier_.set_value_no_signal(opening_large_ui_multiplier_)
	select_path_(board_option_, kBoardPaths, opening_board_path_)
	select_stone_paths_(opening_black_path_, opening_white_path_)
	select_move_number_settings_(
		opening_move_number_mode_, opening_move_number_count_
	)
	absolute_move_numbers_.set_pressed_no_signal(
		opening_absolute_move_numbers_
	)
	playback_interval_seconds_.set_value_no_signal(
		opening_playback_interval_seconds_
	)
	stone_sound_volume_.set_value_no_signal(opening_stone_sound_volume_)
	update_stone_sound_volume_label_()
	move_confirmation_.set_pressed_no_signal(opening_move_confirmation_)
	move_confirmation_method_.select(opening_move_confirmation_method_)
	update_move_confirmation_method_enabled_(true)
	pptx_image_format_.select(opening_pptx_image_format_)
	pptx_board_coordinates_.set_pressed_no_signal(
		opening_pptx_board_coordinates_
	)
	katago_executable_path_.text = "" if executable_path_invalid \
		else opening_katago_executable_path_
	katago_model_path_.text = "" if model_path_invalid \
		else opening_katago_model_path_
	katago_human_model_path_.text = "" if human_model_path_invalid \
		else opening_katago_human_model_path_
	katago_human_max_visits_.set_value_no_signal(
		opening_katago_human_max_visits_
	)
	katago_human_resign_suggestion_.set_pressed_no_signal(
		opening_katago_human_resign_suggestion_
	)
	katago_analysis_config_path_.text = "" if config_path_invalid \
		else opening_katago_analysis_config_path_
	katago_o3_optimize_.set_pressed_no_signal(opening_katago_o3_optimize_)
	katago_o3_profile_.set_pressed_no_signal(opening_katago_o3_profile_)
	katago_max_visits_.set_value_no_signal(opening_katago_max_visits_)
	katago_territory_visits_.set_value_no_signal(
		opening_katago_territory_visits_
	)
	katago_report_interval_seconds_.set_value_no_signal(
		opening_katago_report_interval_seconds_
	)
	katago_hover_preview_.set_pressed_no_signal(opening_katago_hover_preview_)
	katago_hover_interval_.set_value_no_signal(opening_katago_hover_interval_)
	katago_analysis_pv_length_.set_value_no_signal(
		opening_katago_analysis_pv_length_
	)
	katago_extra_board_candidates_.set_value_no_signal(
		opening_katago_extra_board_candidates_
	)
	katago_primary_candidate_opacity_.set_value_no_signal(
		opening_katago_primary_candidate_opacity_
	)
	katago_extra_candidate_opacity_.set_value_no_signal(
		opening_katago_extra_candidate_opacity_
	)
	katago_show_score_lead_.set_pressed_no_signal(
		opening_katago_show_score_lead_
	)
	katago_show_score_lead_on_board_.set_pressed_no_signal(
		opening_katago_show_score_lead_on_board_
	)
	update_katago_show_score_lead_on_board_enabled_(true)
	katago_game_analysis_visits_.set_value_no_signal(
		opening_katago_game_analysis_visits_
	)
	updating_options_ = false
	update_custom_move_count_editable_()
	action_bar_.visible = has_staged_changes_()
	error_label_.hide()
	if executable_path_invalid or model_path_invalid or config_path_invalid:
		var invalid_items: PackedStringArray = PackedStringArray()
		if executable_path_invalid:
			invalid_items.append(tr("KataGo 可执行文件"))
		if model_path_invalid:
			invalid_items.append(tr("神经网络模型"))
		if config_path_invalid:
			invalid_items.append(tr("分析配置文件"))
		update_katago_path_status_(
			tr("%s路径已失效，请重新选择") % tr("、").join(invalid_items),
			kStatusErrorColor
		)
	else:
		refresh_katago_path_status_()
	if human_model_path_invalid:
		update_katago_human_path_status_(
			tr("Human SL 模型路径已失效，请重新选择"), kStatusErrorColor
		)
	else:
		refresh_katago_human_path_status_()
	settings_panel_.show()
	close_button_.show()
	scroll_button_bar_.show()
	settings_scroll_target_ = settings_scroll_.get_v_scroll_bar().value
	call_deferred(&"position_panel_left_buttons_")
	call_deferred(&"update_scroll_buttons_")


func close_panel_() -> void:
	cancel_settings_scroll_tween_()
	if OS.has_feature("mobile"):
		cancel_mobile_spinbox_long_press_()
		for node: Node in settings_panel_.find_children("*", "SpinBox", true, false):
			var line_edit: LineEdit = (node as SpinBox).get_line_edit()
			line_edit.unedit()
			line_edit.release_focus()
			reset_mobile_spinbox_editing_(line_edit)
	if not opening_language_.is_empty():
		SettingsStore.preview_language(opening_language_)
	cancel_katago_test_()
	cancel_katago_benchmark_()
	cancel_katago_model_import_()
	cleanup_pending_imported_model_()
	cleanup_pending_imported_human_model_()
	pending_katago_benchmark_threads_ = 0
	pending_katago_benchmark_batch_size_ = 0
	pending_katago_human_benchmark_threads_ = 0
	pending_katago_human_benchmark_batch_size_ = 0
	katago_benchmark_previous_analysis_config_path_ = ""
	katago_benchmark_confirmation_.hide()
	katago_human_benchmark_save_confirmation_.hide()
	katago_human_benchmark_path_alert_.hide()
	katago_benchmark_cancel_confirmation_.hide()
	katago_benchmark_apply_error_.hide()
	katago_benchmark_window_.hide()
	settings_panel_.hide()
	close_button_.hide()
	action_bar_.hide()
	scroll_button_bar_.hide()
	error_label_.hide()


func select_path_(
		option: OptionButton,
		paths: Array[String],
		path: String
) -> void:
	var option_index: int = paths.find(path)
	option.select(maxi(option_index, 0))


func select_language_(locale: String) -> void:
	var option_index: int = kLanguageLocales.find(locale)
	language_option_.select(maxi(option_index, 0))


func selected_language_() -> String:
	var option_index: int = clampi(
		language_option_.selected, 0, kLanguageLocales.size() - 1
	)
	return kLanguageLocales[option_index]


func on_language_selected_(_index: int) -> void:
	if updating_options_:
		return
	SettingsStore.preview_language(selected_language_())
	refresh_localized_options_()
	on_option_selected_(0)


func select_stone_paths_(black_path: String, white_path: String) -> void:
	var option_index: int = -1
	for index in range(kStoneBlackPaths.size()):
		if kStoneBlackPaths[index] == black_path \
				and kStoneWhitePaths[index] == white_path:
			option_index = index
			break
	stone_option_.select(maxi(option_index, 0))


func select_move_number_settings_(mode: int, count: int) -> void:
	var selected_mode: int = clampi(
		mode,
		SettingsStore.kMoveNumberModeOne,
		SettingsStore.kMoveNumberModeCustom
	)
	one_move_.set_pressed_no_signal(
		selected_mode == SettingsStore.kMoveNumberModeOne
	)
	ten_moves_.set_pressed_no_signal(
		selected_mode == SettingsStore.kMoveNumberModeTen
	)
	all_moves_.set_pressed_no_signal(
		selected_mode == SettingsStore.kMoveNumberModeAll
	)
	custom_moves_.set_pressed_no_signal(
		selected_mode == SettingsStore.kMoveNumberModeCustom
	)
	custom_move_count_.set_value_no_signal(float(maxi(count, 1)))


func on_move_number_option_toggled_(_pressed: bool) -> void:
	if updating_options_:
		return
	update_custom_move_count_editable_()
	on_option_selected_(0)


func on_custom_move_count_changed_(_value: float) -> void:
	on_option_selected_(0)


func on_absolute_move_numbers_toggled_(_pressed: bool) -> void:
	on_option_selected_(0)


func on_playback_interval_changed_(_value: float) -> void:
	on_option_selected_(0)


func on_katago_max_visits_changed_(_value: float) -> void:
	on_option_selected_(0)


func on_katago_human_max_visits_changed_(_value: float) -> void:
	pending_katago_human_benchmark_threads_ = 0
	pending_katago_human_benchmark_batch_size_ = 0
	on_option_selected_(0)


func on_katago_analysis_option_changed_(_value: float) -> void:
	on_option_selected_(0)


func on_katago_boolean_option_changed_(_value: bool) -> void:
	on_option_selected_(0)


func on_move_confirmation_toggled_(_pressed: bool) -> void:
	update_move_confirmation_method_enabled_(true)
	on_option_selected_(0)


func update_move_confirmation_method_enabled_(controls_enabled: bool) -> void:
	move_confirmation_method_.disabled = \
		not controls_enabled or not move_confirmation_.button_pressed


func on_katago_show_score_lead_toggled_(_pressed: bool) -> void:
	update_katago_show_score_lead_on_board_enabled_(true)
	on_option_selected_(0)


func update_katago_show_score_lead_on_board_enabled_(enabled: bool) -> void:
	if not katago_show_score_lead_.button_pressed:
		katago_show_score_lead_on_board_.set_pressed_no_signal(false)
	katago_show_score_lead_on_board_.disabled = \
		not enabled or not katago_show_score_lead_.button_pressed


func on_katago_path_changed_(_value: String) -> void:
	if updating_options_:
		return
	pending_katago_benchmark_threads_ = 0
	pending_katago_benchmark_batch_size_ = 0
	if not katago_test_process_.is_empty():
		cancel_katago_test_()
	if not katago_benchmark_process_.is_empty():
		cancel_katago_benchmark_()
	refresh_katago_path_status_()
	refresh_katago_human_path_status_()
	on_option_selected_(0)


func on_katago_human_path_changed_(_value: String) -> void:
	if updating_options_:
		return
	pending_katago_human_benchmark_threads_ = 0
	pending_katago_human_benchmark_batch_size_ = 0
	if is_katago_benchmark_running_():
		cancel_katago_benchmark_()
	refresh_katago_human_path_status_()
	on_option_selected_(0)


func update_custom_move_count_editable_() -> void:
	custom_move_count_.editable = custom_moves_.button_pressed


func on_option_selected_(_index: int) -> void:
	if updating_options_:
		return
	error_label_.hide()
	action_bar_.visible = has_staged_changes_()


func has_staged_changes_() -> bool:
	return pending_katago_benchmark_threads_ > 0 \
		or pending_katago_human_benchmark_threads_ > 0 \
		or selected_language_() != opening_language_ \
		or selected_horizontal_safe_margin_() \
			!= opening_horizontal_safe_margin_ \
		or selected_board_width_percentage_() \
			!= opening_board_width_percentage_ \
		or selected_large_ui_() != opening_large_ui_ \
		or not is_equal_approx(
			selected_large_ui_multiplier_(), opening_large_ui_multiplier_
		) \
		or selected_board_path_() != opening_board_path_ \
		or selected_black_path_() != opening_black_path_ \
		or selected_white_path_() != opening_white_path_ \
		or selected_move_number_mode_() != opening_move_number_mode_ \
		or selected_move_number_count_() != opening_move_number_count_ \
		or selected_absolute_move_numbers_() != opening_absolute_move_numbers_ \
		or selected_stone_sound_volume_() != opening_stone_sound_volume_ \
		or selected_move_confirmation_() != opening_move_confirmation_ \
		or selected_move_confirmation_method_() \
			!= opening_move_confirmation_method_ \
		or selected_pptx_image_format_() != opening_pptx_image_format_ \
		or selected_pptx_board_coordinates_() \
			!= opening_pptx_board_coordinates_ \
		or selected_katago_executable_path_() \
			!= opening_katago_executable_path_ \
		or selected_katago_model_path_() != opening_katago_model_path_ \
		or selected_katago_human_model_path_() \
			!= opening_katago_human_model_path_ \
		or selected_katago_human_max_visits_() \
			!= opening_katago_human_max_visits_ \
		or selected_katago_human_resign_suggestion_() \
			!= opening_katago_human_resign_suggestion_ \
		or selected_katago_analysis_config_path_() \
			!= opening_katago_analysis_config_path_ \
		or katago_o3_optimize_.button_pressed != opening_katago_o3_optimize_ \
		or katago_o3_profile_.button_pressed != opening_katago_o3_profile_ \
		or selected_katago_max_visits_() != opening_katago_max_visits_ \
		or selected_katago_territory_visits_() \
			!= opening_katago_territory_visits_ \
		or not is_equal_approx(
			selected_katago_report_interval_seconds_(),
			opening_katago_report_interval_seconds_
		) or selected_katago_analysis_pv_length_() \
			!= opening_katago_analysis_pv_length_ \
		or katago_hover_preview_.button_pressed != opening_katago_hover_preview_ \
		or not is_equal_approx(katago_hover_interval_.value, opening_katago_hover_interval_) \
		or selected_katago_extra_board_candidates_() \
			!= opening_katago_extra_board_candidates_ \
		or selected_katago_primary_candidate_opacity_() \
			!= opening_katago_primary_candidate_opacity_ \
		or selected_katago_extra_candidate_opacity_() \
			!= opening_katago_extra_candidate_opacity_ \
		or selected_katago_show_score_lead_() \
			!= opening_katago_show_score_lead_ \
		or selected_katago_show_score_lead_on_board_() \
			!= opening_katago_show_score_lead_on_board_ \
		or selected_katago_game_analysis_visits_() \
			!= opening_katago_game_analysis_visits_ \
		or not is_equal_approx(
			selected_playback_interval_seconds_(),
			opening_playback_interval_seconds_
		)


func selected_board_path_() -> String:
	return kBoardPaths[maxi(board_option_.selected, 0)]


func selected_horizontal_safe_margin_() -> int:
	return clampi(
		roundi(horizontal_safe_margin_.value),
		0,
		SettingsStore.kHorizontalSafeMarginMaximum
	)


func selected_board_width_percentage_() -> int:
	return clampi(
		roundi(board_width_percentage_.value),
		SettingsStore.kBoardWidthPercentageMinimum,
		SettingsStore.kBoardWidthPercentageMaximum
	)


func selected_large_ui_() -> bool:
	return large_ui_.button_pressed


func selected_large_ui_multiplier_() -> float:
	return large_ui_multiplier_.value


func selected_black_path_() -> String:
	return kStoneBlackPaths[maxi(stone_option_.selected, 0)]


func selected_white_path_() -> String:
	return kStoneWhitePaths[maxi(stone_option_.selected, 0)]


func selected_move_number_mode_() -> int:
	if ten_moves_.button_pressed:
		return SettingsStore.kMoveNumberModeTen
	if all_moves_.button_pressed:
		return SettingsStore.kMoveNumberModeAll
	if custom_moves_.button_pressed:
		return SettingsStore.kMoveNumberModeCustom
	return SettingsStore.kMoveNumberModeOne


func selected_move_number_count_() -> int:
	return maxi(roundi(custom_move_count_.value), 1)



func selected_absolute_move_numbers_() -> bool:
	return absolute_move_numbers_.button_pressed


func selected_playback_interval_seconds_() -> float:
	return clampf(playback_interval_seconds_.value, 0.1, 60.0)


func selected_stone_sound_volume_() -> int:
	return clampi(
		roundi(stone_sound_volume_.value),
		SettingsStore.kStoneSoundVolumeMinimum,
		SettingsStore.kStoneSoundVolumeMaximum
	)


func selected_move_confirmation_() -> bool:
	return move_confirmation_.button_pressed


func selected_move_confirmation_method_() -> int:
	return clampi(
		move_confirmation_method_.selected,
		SettingsStore.kMoveConfirmationMethodIcons,
		SettingsStore.kMoveConfirmationMethodSecondClick
	)


func on_stone_sound_volume_changed_(_value: float) -> void:
	update_stone_sound_volume_label_()
	on_option_selected_(0)


func update_stone_sound_volume_label_() -> void:
	stone_sound_volume_value_.text = \
		str(selected_stone_sound_volume_()) + "%"


func selected_pptx_image_format_() -> int:
	return clampi(
		pptx_image_format_.selected,
		SettingsStore.kPptxImageFormatSvg,
		SettingsStore.kPptxImageFormatPng
	)


func selected_pptx_board_coordinates_() -> bool:
	return pptx_board_coordinates_.button_pressed


func selected_katago_executable_path_() -> String:
	return katago_executable_path_.text.strip_edges()


func selected_katago_model_path_() -> String:
	return katago_model_path_.text.strip_edges()


func selected_katago_human_model_path_() -> String:
	return katago_human_model_path_.text.strip_edges()


func selected_katago_analysis_config_path_() -> String:
	return katago_analysis_config_path_.text.strip_edges()


func selected_katago_max_visits_() -> int:
	return maxi(roundi(katago_max_visits_.value), 1)


func selected_katago_territory_visits_() -> int:
	return maxi(roundi(katago_territory_visits_.value), 1)


func selected_katago_human_max_visits_() -> int:
	return maxi(roundi(katago_human_max_visits_.value), 1)


func selected_katago_human_resign_suggestion_() -> bool:
	return katago_human_resign_suggestion_.button_pressed


func selected_katago_report_interval_seconds_() -> float:
	return clampf(katago_report_interval_seconds_.value, 0.1, 60.0)


func selected_katago_analysis_pv_length_() -> int:
	return maxi(roundi(katago_analysis_pv_length_.value), 1)


func selected_katago_extra_board_candidates_() -> int:
	return clampi(
		roundi(katago_extra_board_candidates_.value),
		0,
		SettingsStore.kKatagoExtraBoardCandidatesMaximum
	)


func selected_katago_primary_candidate_opacity_() -> int:
	return clampi(
		roundi(katago_primary_candidate_opacity_.value),
		SettingsStore.kKatagoCandidateOpacityMinimum,
		SettingsStore.kKatagoCandidateOpacityMaximum
	)


func selected_katago_extra_candidate_opacity_() -> int:
	return clampi(
		roundi(katago_extra_candidate_opacity_.value),
		SettingsStore.kKatagoCandidateOpacityMinimum,
		SettingsStore.kKatagoCandidateOpacityMaximum
	)


func selected_katago_show_score_lead_() -> bool:
	return katago_show_score_lead_.button_pressed


func selected_katago_show_score_lead_on_board_() -> bool:
	return katago_show_score_lead_on_board_.button_pressed


func selected_katago_game_analysis_visits_() -> int:
	return maxi(roundi(katago_game_analysis_visits_.value), 1)


func on_confirm_pressed_() -> void:
	if not is_finite(selected_large_ui_multiplier_()) \
			or selected_large_ui_multiplier_() \
			< SettingsStore.kLargeUiMultiplierMinimum \
			or selected_large_ui_multiplier_() \
			> SettingsStore.kLargeUiMultiplierMaximum:
		error_label_.text = tr("界面UI缩放倍率必须在 0.5 到 2.0 之间。")
		error_label_.show()
		return
	var katago_validation_error: String = validate_selected_katago_paths_()
	if not katago_validation_error.is_empty():
		error_label_.text = katago_validation_error
		error_label_.show()
		return
	var human_validation_error: String = validate_selected_katago_human_path_()
	if not human_validation_error.is_empty():
		error_label_.text = human_validation_error
		error_label_.show()
		return
	if pending_katago_benchmark_threads_ > 0:
		var write_error: Error = \
			SettingsStore.write_managed_katago_analysis_config(
				pending_katago_benchmark_threads_,
				pending_katago_benchmark_batch_size_
			)
		if write_error != OK:
			error_label_.text = tr("写入性能配置失败：%s") \
				% error_string(write_error)
			error_label_.show()
			return
	if pending_katago_human_benchmark_threads_ > 0:
		var human_write_error: Error = \
			SettingsStore.write_managed_katago_human_analysis_config(
				pending_katago_human_benchmark_threads_,
				pending_katago_human_benchmark_batch_size_
			)
		if human_write_error != OK:
			error_label_.text = tr("写入仿人棋性能配置失败：%s") \
				% error_string(human_write_error)
			error_label_.show()
			return

	var previous_model_path: String = opening_katago_model_path_
	var previous_human_model_path: String = opening_katago_human_model_path_
	var error: Error = SettingsStore.set_settings(
		selected_language_(),
		selected_board_path_(),
		selected_black_path_(),
		selected_white_path_(),
		selected_move_number_mode_(),
		selected_move_number_count_(),
		selected_absolute_move_numbers_(),
		selected_playback_interval_seconds_(),
		selected_stone_sound_volume_(),
		selected_horizontal_safe_margin_(),
		selected_board_width_percentage_(),
		selected_large_ui_(),
		selected_large_ui_multiplier_(),
		selected_move_confirmation_(),
		selected_move_confirmation_method_(),
		selected_pptx_image_format_(),
		selected_pptx_board_coordinates_(),
		selected_katago_executable_path_(),
		selected_katago_model_path_(),
		selected_katago_max_visits_(),
		selected_katago_territory_visits_(),
		selected_katago_report_interval_seconds_(),
		selected_katago_analysis_pv_length_(),
		selected_katago_extra_board_candidates_(),
		selected_katago_primary_candidate_opacity_(),
		selected_katago_extra_candidate_opacity_(),
		selected_katago_show_score_lead_(),
		selected_katago_show_score_lead_on_board_(),
		selected_katago_game_analysis_visits_(),
		selected_katago_analysis_config_path_(),
		selected_katago_human_model_path_(),
		selected_katago_human_max_visits_(),
		selected_katago_human_resign_suggestion_(),
		katago_o3_profile_.button_pressed,
		katago_o3_optimize_.button_pressed,
		katago_hover_preview_.button_pressed,
		katago_hover_interval_.value
	)
	if error != OK:
		error_label_.text = tr("保存设置失败：%s") % error_string(error)
		error_label_.show()
		return

	opening_language_ = selected_language_()
	opening_board_path_ = selected_board_path_()
	opening_black_path_ = selected_black_path_()
	opening_white_path_ = selected_white_path_()
	opening_move_number_mode_ = selected_move_number_mode_()
	opening_move_number_count_ = selected_move_number_count_()
	opening_absolute_move_numbers_ = selected_absolute_move_numbers_()
	opening_playback_interval_seconds_ = selected_playback_interval_seconds_()
	opening_stone_sound_volume_ = selected_stone_sound_volume_()
	opening_horizontal_safe_margin_ = selected_horizontal_safe_margin_()
	opening_board_width_percentage_ = selected_board_width_percentage_()
	opening_large_ui_ = selected_large_ui_()
	opening_large_ui_multiplier_ = selected_large_ui_multiplier_()
	opening_move_confirmation_ = selected_move_confirmation_()
	opening_move_confirmation_method_ = selected_move_confirmation_method_()
	opening_pptx_image_format_ = selected_pptx_image_format_()
	opening_pptx_board_coordinates_ = selected_pptx_board_coordinates_()
	opening_katago_executable_path_ = selected_katago_executable_path_()
	opening_katago_model_path_ = selected_katago_model_path_()
	if previous_model_path != opening_katago_model_path_:
		remove_managed_model_file_(previous_model_path)
	pending_imported_model_path_ = ""
	opening_katago_human_model_path_ = selected_katago_human_model_path_()
	opening_katago_human_max_visits_ = selected_katago_human_max_visits_()
	opening_katago_human_resign_suggestion_ = \
		selected_katago_human_resign_suggestion_()
	if previous_human_model_path != opening_katago_human_model_path_:
		remove_managed_model_file_(previous_human_model_path)
	pending_imported_human_model_path_ = ""
	opening_katago_analysis_config_path_ = \
		selected_katago_analysis_config_path_()
	opening_katago_o3_optimize_ = katago_o3_optimize_.button_pressed
	opening_katago_o3_profile_ = katago_o3_profile_.button_pressed
	opening_katago_max_visits_ = selected_katago_max_visits_()
	opening_katago_territory_visits_ = selected_katago_territory_visits_()
	opening_katago_report_interval_seconds_ = \
		selected_katago_report_interval_seconds_()
	opening_katago_hover_preview_ = katago_hover_preview_.button_pressed
	opening_katago_hover_interval_ = katago_hover_interval_.value
	opening_katago_analysis_pv_length_ = selected_katago_analysis_pv_length_()
	opening_katago_extra_board_candidates_ = \
		selected_katago_extra_board_candidates_()
	opening_katago_primary_candidate_opacity_ = \
		selected_katago_primary_candidate_opacity_()
	opening_katago_extra_candidate_opacity_ = \
		selected_katago_extra_candidate_opacity_()
	opening_katago_show_score_lead_ = selected_katago_show_score_lead_()
	opening_katago_show_score_lead_on_board_ = \
		selected_katago_show_score_lead_on_board_()
	opening_katago_game_analysis_visits_ = \
		selected_katago_game_analysis_visits_()
	pending_katago_benchmark_threads_ = 0
	pending_katago_benchmark_batch_size_ = 0
	pending_katago_human_benchmark_threads_ = 0
	pending_katago_human_benchmark_batch_size_ = 0
	error_label_.hide()
	action_bar_.hide()
	refresh_katago_path_status_()
	refresh_katago_human_path_status_()

func on_restore_pressed_() -> void:
	cleanup_pending_imported_model_()
	cleanup_pending_imported_human_model_()
	pending_katago_benchmark_threads_ = 0
	pending_katago_benchmark_batch_size_ = 0
	pending_katago_human_benchmark_threads_ = 0
	pending_katago_human_benchmark_batch_size_ = 0
	updating_options_ = true
	select_language_(opening_language_)
	horizontal_safe_margin_.set_value_no_signal(
		opening_horizontal_safe_margin_
	)
	board_width_percentage_.set_value_no_signal(
		opening_board_width_percentage_
	)
	large_ui_.set_pressed_no_signal(opening_large_ui_)
	large_ui_multiplier_.set_value_no_signal(opening_large_ui_multiplier_)
	select_path_(board_option_, kBoardPaths, opening_board_path_)
	select_stone_paths_(opening_black_path_, opening_white_path_)
	select_move_number_settings_(
		opening_move_number_mode_, opening_move_number_count_
	)
	absolute_move_numbers_.set_pressed_no_signal(
		opening_absolute_move_numbers_
	)
	playback_interval_seconds_.set_value_no_signal(
		opening_playback_interval_seconds_
	)
	stone_sound_volume_.set_value_no_signal(opening_stone_sound_volume_)
	update_stone_sound_volume_label_()
	move_confirmation_.set_pressed_no_signal(opening_move_confirmation_)
	move_confirmation_method_.select(opening_move_confirmation_method_)
	update_move_confirmation_method_enabled_(true)
	pptx_image_format_.select(opening_pptx_image_format_)
	pptx_board_coordinates_.set_pressed_no_signal(
		opening_pptx_board_coordinates_
	)
	katago_executable_path_.text = opening_katago_executable_path_ \
		if OS.has_feature("mobile") \
			or SettingsStore.is_katago_executable_path_valid(
			opening_katago_executable_path_
		) else ""
	katago_model_path_.text = opening_katago_model_path_ \
		if OS.has_feature("mobile") \
			or SettingsStore.is_katago_model_path_valid(
			opening_katago_model_path_
			) else ""
	katago_human_model_path_.text = opening_katago_human_model_path_ \
		if OS.has_feature("mobile") \
		or SettingsStore.is_katago_model_path_valid(
				opening_katago_human_model_path_
			) else ""
	katago_human_max_visits_.set_value_no_signal(
		opening_katago_human_max_visits_
	)
	katago_human_resign_suggestion_.set_pressed_no_signal(
		opening_katago_human_resign_suggestion_
	)
	katago_analysis_config_path_.text = opening_katago_analysis_config_path_ \
		if OS.has_feature("mobile") \
			or SettingsStore.is_katago_analysis_config_path_valid(
			opening_katago_analysis_config_path_
		) else ""
	katago_o3_optimize_.set_pressed_no_signal(opening_katago_o3_optimize_)
	katago_o3_profile_.set_pressed_no_signal(opening_katago_o3_profile_)
	katago_max_visits_.set_value_no_signal(opening_katago_max_visits_)
	katago_territory_visits_.set_value_no_signal(
		opening_katago_territory_visits_
	)
	katago_report_interval_seconds_.set_value_no_signal(
		opening_katago_report_interval_seconds_
	)
	katago_hover_preview_.set_pressed_no_signal(opening_katago_hover_preview_)
	katago_hover_interval_.set_value_no_signal(opening_katago_hover_interval_)
	katago_analysis_pv_length_.set_value_no_signal(
		opening_katago_analysis_pv_length_
	)
	katago_extra_board_candidates_.set_value_no_signal(
		opening_katago_extra_board_candidates_
	)
	katago_primary_candidate_opacity_.set_value_no_signal(
		opening_katago_primary_candidate_opacity_
	)
	katago_extra_candidate_opacity_.set_value_no_signal(
		opening_katago_extra_candidate_opacity_
	)
	katago_show_score_lead_.set_pressed_no_signal(
		opening_katago_show_score_lead_
	)
	katago_show_score_lead_on_board_.set_pressed_no_signal(
		opening_katago_show_score_lead_on_board_
	)
	update_katago_show_score_lead_on_board_enabled_(true)
	katago_game_analysis_visits_.set_value_no_signal(
		opening_katago_game_analysis_visits_
	)
	updating_options_ = false
	SettingsStore.preview_language(opening_language_)
	refresh_localized_options_()
	update_custom_move_count_editable_()
	error_label_.hide()
	action_bar_.visible = has_staged_changes_()
	refresh_katago_path_status_()
	refresh_katago_human_path_status_()


func on_cancel_pressed_() -> void:
	close_panel_()


func validate_selected_katago_paths_() -> String:
	var model_path: String = selected_katago_model_path_()
	if not model_path.is_empty() \
			and not SettingsStore.is_katago_model_path_valid(model_path):
		return tr("KataGo 神经网络模型路径无效。")
	if OS.has_feature("mobile"):
		return ""
	var executable_path: String = selected_katago_executable_path_()
	if not executable_path.is_empty() \
			and not SettingsStore.is_katago_executable_path_valid(
				executable_path
			):
		return tr("KataGo 可执行文件路径无效。")
	var config_path: String = selected_katago_analysis_config_path_()
	if not SettingsStore.is_katago_analysis_config_path_valid(config_path):
		return tr("KataGo 分析配置文件路径无效。")
	return ""


func validate_selected_katago_human_path_() -> String:
	var model_path: String = selected_katago_human_model_path_()
	if not model_path.is_empty() \
			and not SettingsStore.is_katago_model_path_valid(model_path):
		return tr("KataGo Human SL 模型路径无效。")
	return ""


func validate_selected_katago_engine_paths_() -> String:
	if not SettingsStore.is_katago_executable_path_valid(
			selected_katago_executable_path_()
		):
		return tr("KataGo 可执行文件路径无效。")
	if not SettingsStore.is_katago_model_path_valid(
			selected_katago_model_path_()
		):
		return tr("KataGo 神经网络模型路径无效。")
	return ""


func validate_selected_katago_human_engine_paths_() -> String:
	if not SettingsStore.is_katago_model_path_valid(
			selected_katago_human_model_path_()
		):
		return tr("KataGo Human SL 模型路径无效。")
	if OS.get_name() in ["Android", "iOS"]:
		return ""
	if not SettingsStore.is_katago_executable_path_valid(
			selected_katago_executable_path_()
		):
		return tr("KataGo 可执行文件路径无效。")
	if not SettingsStore.is_katago_model_path_valid(
			selected_katago_model_path_()
		):
		return tr("请先完整配置上方的 KataGo 本地分析模型。")
	return ""


func refresh_katago_path_status_() -> void:
	if OS.get_name() in ["Android", "iOS"]:
		katago_test_button_.disabled = true
		katago_benchmark_button_.disabled = \
			is_katago_benchmark_running_()
		var model_path: String = selected_katago_model_path_()
		if model_path.is_empty():
			update_katago_path_status_(
				tr("使用 iOS 内置 KataGo Metal 模型") if OS.get_name() == "iOS" else tr("使用 Android 内置 KataGo 模型"), kStatusValidColor
			)
		elif SettingsStore.is_katago_model_path_valid(model_path):
			update_katago_path_status_(
				tr("使用外置模型：%s") % model_path.get_file(),
				kStatusValidColor
			)
		else:
			update_katago_path_status_(
				tr("外置模型已失效，将使用内置模型"), kStatusErrorColor
			)
		return
	var executable_path: String = selected_katago_executable_path_()
	var model_path: String = selected_katago_model_path_()
	var config_path: String = selected_katago_analysis_config_path_()
	var executable_valid: bool = \
		SettingsStore.is_katago_executable_path_valid(executable_path)
	var model_valid: bool = SettingsStore.is_katago_model_path_valid(model_path)
	var config_valid: bool = \
		SettingsStore.is_katago_analysis_config_path_valid(config_path)
	var process_running: bool = not katago_test_process_.is_empty() \
		or not katago_benchmark_process_.is_empty()
	katago_test_button_.disabled = process_running
	katago_benchmark_button_.disabled = process_running
	if executable_path.is_empty() and model_path.is_empty():
		update_katago_path_status_(tr("尚未配置"), kStatusNeutralColor)
	elif not executable_path.is_empty() and not executable_valid:
		update_katago_path_status_(
			tr("KataGo 可执行文件路径无效"), kStatusErrorColor
		)
	elif not model_path.is_empty() and not model_valid:
		update_katago_path_status_(
			tr("神经网络模型路径无效"), kStatusErrorColor
		)
	elif not executable_valid:
		update_katago_path_status_(
			tr("请选择 KataGo 可执行文件"), kStatusNeutralColor
		)
	elif not model_valid:
		update_katago_path_status_(
			tr("请选择神经网络模型"), kStatusNeutralColor
		)
	elif not config_valid:
		update_katago_path_status_(
			tr("请选择有效的KataGo分析配置文件"), kStatusNeutralColor
		)
	else:
		update_katago_path_status_(tr("配置有效，可以测试"), kStatusValidColor)


func update_katago_path_status_(message: String, color: Color) -> void:
	katago_status_.text = message
	katago_status_.add_theme_color_override(&"font_color", color)


func refresh_katago_human_path_status_() -> void:
	var model_path: String = selected_katago_human_model_path_()
	var model_valid: bool = SettingsStore.is_katago_model_path_valid(model_path)
	var engine_valid: bool = OS.get_name() in ["Android", "iOS"] or (
		SettingsStore.is_katago_executable_path_valid(
			selected_katago_executable_path_()
		) and SettingsStore.is_katago_model_path_valid(
			selected_katago_model_path_()
		)
	)
	katago_human_benchmark_button_.disabled = \
		is_katago_benchmark_running_() or not engine_valid
	if model_path.is_empty():
		update_katago_human_path_status_(
			tr("尚未配置 Human SL 模型"), kStatusNeutralColor
		)
	elif not model_valid:
		update_katago_human_path_status_(
			tr("Human SL 模型路径无效"), kStatusErrorColor
		)
	elif not engine_valid:
		update_katago_human_path_status_(
			tr("请先完成上方 KataGo 本地分析配置"), kStatusNeutralColor
		)
	else:
		update_katago_human_path_status_(
			tr("Human SL 模型配置有效，可以检测"), kStatusValidColor
		)


func update_katago_human_path_status_(message: String, color: Color) -> void:
	katago_human_status_.text = message
	katago_human_status_.add_theme_color_override(&"font_color", color)


func on_katago_executable_browse_pressed_() -> void:
	if focus_active_katago_file_dialog_():
		return
	set_dialog_current_path_(
		katago_executable_dialog_, selected_katago_executable_path_()
	)
	active_katago_file_dialog_ = katago_executable_dialog_
	katago_executable_dialog_.popup_centered_ratio(0.8)


func on_katago_model_browse_pressed_() -> void:
	if OS.get_name() == "iOS":
		open_ios_model_picker_(false)
		return
	if focus_active_katago_file_dialog_():
		return
	if OS.get_name() != "Android":
		set_dialog_current_path_(
			katago_model_dialog_, selected_katago_model_path_()
		)
	active_katago_file_dialog_ = katago_model_dialog_
	katago_model_dialog_.popup_centered_ratio(0.8)


func on_katago_human_model_browse_pressed_() -> void:
	if OS.get_name() == "iOS":
		open_ios_model_picker_(true)
		return
	if focus_active_katago_file_dialog_():
		return
	if OS.get_name() != "Android":
		set_dialog_current_path_(
			katago_human_model_dialog_, selected_katago_human_model_path_()
		)
	active_katago_file_dialog_ = katago_human_model_dialog_
	katago_human_model_dialog_.popup_centered_ratio(0.8)


func on_katago_config_browse_pressed_() -> void:
	if focus_active_katago_file_dialog_():
		return
	set_dialog_current_path_(
		katago_config_dialog_, selected_katago_analysis_config_path_()
	)
	active_katago_file_dialog_ = katago_config_dialog_
	katago_config_dialog_.popup_centered_ratio(0.8)


func focus_active_katago_file_dialog_() -> bool:
	if ios_model_picker_ != null:
		return true
	if active_katago_file_dialog_ != null:
		active_katago_file_dialog_.grab_focus()
		return true
	var dialogs: Array[FileDialog] = [
		katago_executable_dialog_,
		katago_model_dialog_,
		katago_human_model_dialog_,
		katago_config_dialog_
	]
	for dialog: FileDialog in dialogs:
		if dialog.visible:
			active_katago_file_dialog_ = dialog
			dialog.grab_focus()
			return true
	return false


func on_katago_file_dialog_canceled_() -> void:
	active_katago_file_dialog_ = null


func set_dialog_current_path_(dialog: FileDialog, path: String) -> void:
	if path.is_empty():
		return
	if FileAccess.file_exists(path):
		dialog.current_path = path


func on_katago_executable_selected_(path: String) -> void:
	active_katago_file_dialog_ = null
	katago_executable_path_.text = path
	refresh_katago_path_status_()
	on_option_selected_(0)


func open_ios_model_picker_(human_model: bool) -> void:
	if focus_active_katago_file_dialog_() or katago_model_importer_ != null:
		return
	ios_model_picker_ = IOSModelPicker.new()
	add_child(ios_model_picker_)
	ios_model_picker_.completed.connect(on_ios_model_selected_.bind(human_model))
	if not ios_model_picker_.open_file():
		ios_model_picker_.queue_free()
		ios_model_picker_ = null
		importing_human_model_ = human_model
		update_active_model_import_status_(tr("无法打开 iOS 文件选择器。"), kStatusErrorColor)


func on_ios_model_selected_(result: Dictionary, human_model: bool) -> void:
	ios_model_picker_ = null
	if bool(result.get("cancelled", false)):
		return
	importing_human_model_ = human_model
	var message: String = str(result.get("error", ""))
	if not message.is_empty():
		update_active_model_import_status_(tr(message), kStatusErrorColor)
		return
	ios_model_source_path_ = str(result.get("path", ""))
	start_katago_model_import_(ios_model_source_path_, human_model)


func cleanup_ios_model_source_() -> void:
	if ios_model_source_path_.is_empty():
		return
	var error: Error = DirAccess.remove_absolute(ios_model_source_path_)
	if error != OK and error != ERR_FILE_NOT_FOUND:
		push_warning("Unable to remove temporary iOS model: %s" % error_string(error))
	ios_model_source_path_ = ""


func on_katago_model_selected_(path: String) -> void:
	active_katago_file_dialog_ = null
	if OS.get_name() in ["Android", "iOS"]:
		start_katago_model_import_(path, false)
		return
	katago_model_path_.text = path
	refresh_katago_path_status_()
	on_option_selected_(0)


func on_katago_human_model_selected_(path: String) -> void:
	active_katago_file_dialog_ = null
	if OS.get_name() in ["Android", "iOS"]:
		start_katago_model_import_(path, true)
		return
	katago_human_model_path_.text = path
	refresh_katago_human_path_status_()
	on_option_selected_(0)


func on_katago_model_use_builtin_pressed_() -> void:
	if OS.get_name() not in ["Android", "iOS"] or katago_model_importer_ != null:
		return
	cleanup_pending_imported_model_()
	katago_model_path_.text = ""
	refresh_katago_path_status_()
	on_option_selected_(0)


func start_katago_model_import_(source_path: String, human_model: bool) -> void:
	if katago_model_importer_ != null:
		return
	importing_human_model_ = human_model
	katago_model_importer_ = KataGoAndroidModelImporter.new(
		"human" if human_model else "analysis"
	)
	add_child(katago_model_importer_)
	katago_model_importer_.progress_changed.connect(
		on_katago_model_import_progress_
	)
	katago_model_importer_.completed.connect(on_katago_model_import_completed_)
	set_katago_controls_enabled_(false)
	update_active_model_import_status_(tr("正在导入外置模型…"), kStatusCanceledColor)
	if not katago_model_importer_.start_import(source_path):
		katago_model_importer_ = null
		cleanup_ios_model_source_()
		set_katago_controls_enabled_(true)


func on_katago_model_import_progress_(copied_bytes: int, total_bytes: int) -> void:
	var percent: int = 0
	if total_bytes > 0:
		percent = clampi(roundi(float(copied_bytes) * 100.0 / total_bytes), 0, 100)
	update_active_model_import_status_(
		tr("正在导入外置模型…%d%%") % percent,
		kStatusCanceledColor
	)


func on_katago_model_import_completed_(
	succeeded: bool,
	model_path: String,
	model_name: String,
	message: String
) -> void:
	cleanup_ios_model_source_()
	katago_model_importer_ = null
	set_katago_controls_enabled_(true)
	if not succeeded:
		update_active_model_import_status_(message, kStatusErrorColor)
		importing_human_model_ = false
		return
	if importing_human_model_:
		cleanup_pending_imported_human_model_()
		pending_imported_human_model_path_ = model_path
		katago_human_model_path_.text = model_path
	else:
		cleanup_pending_imported_model_()
		pending_imported_model_path_ = model_path
		katago_model_path_.text = model_path
	update_active_model_import_status_(
		tr("已导入模型 %s，请点击绿✓保存设置") % model_name,
		kStatusValidColor
	)
	action_bar_.visible = has_staged_changes_()
	importing_human_model_ = false


func update_active_model_import_status_(message: String, color: Color) -> void:
	if importing_human_model_:
		update_katago_human_path_status_(message, color)
	else:
		update_katago_path_status_(message, color)


func cancel_katago_model_import_() -> void:
	if ios_model_picker_ != null:
		ios_model_picker_.queue_free()
		ios_model_picker_ = null
	if katago_model_importer_ == null:
		return
	var importer: KataGoAndroidModelImporter = katago_model_importer_
	katago_model_importer_ = null
	importer.cancel_import()
	importing_human_model_ = false
	set_katago_controls_enabled_(true)
	cleanup_ios_model_source_()


func cleanup_pending_imported_model_() -> void:
	if pending_imported_model_path_.is_empty():
		return
	remove_managed_model_file_(pending_imported_model_path_)
	pending_imported_model_path_ = ""


func cleanup_pending_imported_human_model_() -> void:
	if pending_imported_human_model_path_.is_empty():
		return
	remove_managed_model_file_(pending_imported_human_model_path_)
	pending_imported_human_model_path_ = ""


func remove_managed_model_file_(path: String) -> void:
	if not path.begins_with("user://katago/models/") \
			or not FileAccess.file_exists(path):
		return
	DirAccess.remove_absolute(ProjectSettings.globalize_path(path))


func on_katago_config_selected_(path: String) -> void:
	active_katago_file_dialog_ = null
	katago_analysis_config_path_.text = path
	refresh_katago_path_status_()
	on_option_selected_(0)


func on_katago_test_pressed_() -> void:
	if not katago_test_process_.is_empty():
		return
	var validation_error: String = validate_selected_katago_engine_paths_()
	if not validation_error.is_empty():
		update_katago_path_status_(validation_error, kStatusErrorColor)
		return
	if not SettingsStore.is_katago_executable_path_valid(
			selected_katago_executable_path_()
		) or not SettingsStore.is_katago_model_path_valid(
			selected_katago_model_path_()
		):
		update_katago_path_status_(
			tr("请先完整配置有效路径"), kStatusErrorColor
		)
		return

	var process: Dictionary = OS.execute_with_pipe(
		selected_katago_executable_path_(),
		PackedStringArray(["version"]),
		false
	)
	if process.is_empty():
		update_katago_path_status_(
			tr("无法启动 KataGo"), kStatusErrorColor
		)
		return
	katago_test_process_ = process
	katago_test_output_ = ""
	katago_test_started_msec_ = Time.get_ticks_msec()
	set_katago_controls_enabled_(false)
	update_katago_path_status_(tr("正在检测 KataGo…"), kStatusNeutralColor)
	set_process(true)


func _process(_delta: float) -> void:
	if not katago_benchmark_process_.is_empty():
		process_katago_benchmark_()
		return
	if katago_test_process_.is_empty():
		set_process(false)
		return
	read_katago_test_output_()
	var pid: int = int(katago_test_process_.get("pid", -1))
	if pid > 0 and OS.is_process_running(pid):
		if Time.get_ticks_msec() - katago_test_started_msec_ \
				>= kKatagoTestTimeoutMsec:
			var _kill_error: Error = OS.kill(pid)
			finish_katago_test_(false, tr("KataGo 检测超时"))
		return

	read_katago_test_output_()
	var version_line: String = find_katago_version_line_(katago_test_output_)
	if version_line.is_empty():
		finish_katago_test_(false, tr("该文件不是可识别的 KataGo 程序"))
	else:
		finish_katago_test_(true, tr("已检测：%s") % version_line)


func read_katago_test_output_() -> void:
	append_katago_pipe_output_("stdio")
	append_katago_pipe_output_("stderr")


func append_katago_pipe_output_(key: String) -> void:
	var pipe_value: Variant = katago_test_process_.get(key)
	var pipe: FileAccess = pipe_value as FileAccess
	if pipe == null:
		return
	var available_bytes: int = pipe.get_length()
	if available_bytes <= 0:
		return
	var bytes: PackedByteArray = pipe.get_buffer(available_bytes)
	katago_test_output_ += bytes.get_string_from_utf8()


func find_katago_version_line_(output: String) -> String:
	for line: String in output.split("\n", false):
		var trimmed_line: String = line.strip_edges()
		if trimmed_line.begins_with("KataGo v"):
			return trimmed_line
	return ""


func finish_katago_test_(succeeded: bool, message: String) -> void:
	close_katago_test_pipes_()
	katago_test_process_.clear()
	katago_test_started_msec_ = 0
	set_process(false)
	set_katago_controls_enabled_(true)
	update_katago_path_status_(
		message,
		kStatusValidColor if succeeded else kStatusErrorColor
	)


func cancel_katago_test_() -> void:
	if katago_test_process_.is_empty():
		return
	var pid: int = int(katago_test_process_.get("pid", -1))
	if pid > 0 and OS.is_process_running(pid):
		var _kill_error: Error = OS.kill(pid)
	close_katago_test_pipes_()
	katago_test_process_.clear()
	katago_test_output_ = ""
	katago_test_started_msec_ = 0
	set_process(false)
	set_katago_controls_enabled_(true)


func on_o3_validation_pressed_() -> void:
	if is_katago_benchmark_running_():
		return
	katago_o3_validation_mode_ = true
	katago_benchmark_human_mode_ = false
	start_katago_benchmark_()


func on_katago_benchmark_pressed_() -> void:
	katago_o3_validation_mode_ = false
	prepare_katago_benchmark_(false)


func on_katago_human_benchmark_pressed_() -> void:
	katago_o3_validation_mode_ = false
	if is_katago_benchmark_running_():
		return
	var selected_path: String = selected_katago_human_model_path_()
	if selected_path.is_empty():
		show_katago_human_benchmark_path_alert_(
			tr("请先选择有效的人类模仿棋模型文件。")
		)
		return
	var saved_path: String = SettingsStore.get_katago_human_model_path().strip_edges()
	if saved_path.is_empty() or saved_path != selected_path:
		katago_human_benchmark_save_confirmation_.dialog_text = tr(
			"当前选择的人类模仿棋模型路径尚未保存。是否保存设置并继续性能检测？"
		)
		DialogLayoutManager.popup_centered(
			katago_human_benchmark_save_confirmation_, Vector2i(600, 210)
		)
		return
	continue_katago_human_benchmark_after_path_check_()


func on_katago_human_benchmark_save_confirmed_() -> void:
	var selected_path: String = selected_katago_human_model_path_()
	if not validate_katago_human_benchmark_model_file_(selected_path):
		return
	on_confirm_pressed_()
	if SettingsStore.get_katago_human_model_path().strip_edges() \
			!= selected_path:
		show_katago_human_benchmark_path_alert_(
			tr("人类模仿棋模型路径未能保存，请检查设置后重试。")
		)
		return
	prepare_katago_benchmark_(true)


func continue_katago_human_benchmark_after_path_check_() -> void:
	if not validate_katago_human_benchmark_model_file_(
			selected_katago_human_model_path_()
		):
		return
	prepare_katago_benchmark_(true)


func validate_katago_human_benchmark_model_file_(path: String) -> bool:
	if path.is_empty() or not FileAccess.file_exists(path) \
			or not SettingsStore.is_katago_model_path_valid(path):
		update_katago_human_path_status_(
			tr("Human SL 模型路径无效"), kStatusErrorColor
		)
		show_katago_human_benchmark_path_alert_(
			tr("人类模仿棋模型文件不存在或无法读取，请重新选择有效路径。")
		)
		return false
	return true


func show_katago_human_benchmark_path_alert_(message: String) -> void:
	katago_human_benchmark_path_alert_.dialog_text = message
	DialogLayoutManager.popup_centered(katago_human_benchmark_path_alert_, Vector2i(600, 210))


func prepare_katago_benchmark_(human_model: bool) -> void:
	if is_katago_benchmark_running_():
		return
	if human_model:
		var human_error: String = validate_selected_katago_human_engine_paths_()
		if not human_error.is_empty():
			update_katago_human_path_status_(human_error, kStatusErrorColor)
			return
	elif OS.get_name() not in ["Android", "iOS"]:
		var validation_error: String = validate_selected_katago_engine_paths_()
		if validation_error.is_empty() and not \
				SettingsStore.is_katago_analysis_config_path_valid(
					selected_katago_analysis_config_path_()
				):
			validation_error = tr("KataGo 分析配置文件路径无效。")
		if not validation_error.is_empty():
			update_katago_path_status_(validation_error, kStatusErrorColor)
			return
	katago_benchmark_human_mode_ = human_model
	katago_benchmark_confirmation_.dialog_text = tr(
		"DIALOG_BENCHMARK_CONFIRMATION_MESSAGE"
	)
	DialogLayoutManager.popup_centered(katago_benchmark_confirmation_, Vector2i(520, 190))


func start_katago_benchmark_() -> void:
	if not katago_o3_validation_mode_:
		if katago_benchmark_human_mode_:
			pending_katago_human_benchmark_threads_ = 0
			pending_katago_human_benchmark_batch_size_ = 0
		else:
			pending_katago_benchmark_threads_ = 0
			pending_katago_benchmark_batch_size_ = 0
	on_option_selected_(0)
	katago_benchmark_output_ = ""
	katago_benchmark_window_.title = tr(
		"KataGo 人类模仿棋自动性能检测"
	) if katago_benchmark_human_mode_ else tr("KataGo 自动性能检测")
	if katago_o3_validation_mode_:
		katago_benchmark_window_.title = tr("数值验证")
	katago_benchmark_output_edit_.text = tr("正在启动 KataGo…")
	set_katago_benchmark_window_state_(kBenchmarkStateRunning)
	# 清除上一次打开时保留的尺寸，再由 Godot 根据父视图的实际可用尺寸计算弹窗大小。
	# 这可以避免最大化窗口和高分屏内容缩放造成物理像素与逻辑尺寸混用。
	katago_benchmark_window_.reset_size()
	katago_benchmark_window_.popup_centered_ratio(0.8)
	set_katago_controls_enabled_(false)
	update_active_benchmark_status_(tr("正在进行数值验证…") if katago_o3_validation_mode_ \
		else tr("正在自动检测性能…"), kStatusNeutralColor)
	if OS.get_name() in ["Android", "iOS"] or katago_benchmark_human_mode_:
		if OS.get_name() in ["Android", "iOS"] \
				and mobile_katago_benchmark_prepare_.is_valid():
			mobile_katago_benchmark_prepare_.call()
		start_embedded_katago_benchmark_()
		return
	var arguments: PackedStringArray = PackedStringArray([
		"benchmark",
		"-model", selected_katago_human_model_path_() \
			if katago_benchmark_human_mode_ else selected_katago_model_path_(),
		"-config", SettingsStore.get_managed_katago_human_analysis_config_path() \
			if katago_benchmark_human_mode_ \
			else selected_katago_analysis_config_path_(),
		"-override-config", "numSearchThreads=6",
		"-v", str(kKatagoBenchmarkVisits),
		"-t", kKatagoBenchmarkThreads,
		"-n", "1",
		"-boardsize", "19",
		"-half-batch-size",
		"-i", str(kKatagoBenchmarkSecondsPerMove)
	])
	var process: Dictionary = OS.execute_with_pipe(
		selected_katago_executable_path_(), arguments, false
	)
	if process.is_empty():
		update_active_benchmark_status_(
			tr("无法启动KataGo性能检测"), kStatusErrorColor
		)
		katago_benchmark_output_edit_.text = tr("无法启动 KataGo benchmark。")
		set_katago_benchmark_window_state_(kBenchmarkStateFailed)
		set_katago_controls_enabled_(true)
		return
	katago_benchmark_process_ = process
	set_process(true)


func start_embedded_katago_benchmark_() -> void:
	katago_embedded_benchmark_ = KataGoEmbeddedBenchmark.new(
		katago_benchmark_human_mode_,
		selected_katago_human_model_path_() if katago_benchmark_human_mode_ else "",
		selected_katago_human_max_visits_()
	)
	add_child(katago_embedded_benchmark_)
	katago_embedded_benchmark_.output_changed.connect(
		on_embedded_katago_benchmark_output_changed_
	)
	katago_embedded_benchmark_.completed.connect(
		on_embedded_katago_benchmark_completed_
	)
	var started: bool = katago_embedded_benchmark_.start_o3_validation() if katago_o3_validation_mode_ \
		else katago_embedded_benchmark_.start_benchmark()
	if not started:
		katago_embedded_benchmark_ = null


func set_mobile_katago_benchmark_prepare_callback(callback: Callable) -> void:
	mobile_katago_benchmark_prepare_ = callback


func on_embedded_katago_benchmark_output_changed_(output: String) -> void:
	katago_benchmark_output_ = output
	katago_benchmark_output_edit_.text = output
	katago_benchmark_output_edit_.scroll_vertical = \
		katago_benchmark_output_edit_.get_line_count()


func on_embedded_katago_benchmark_completed_(
		succeeded: bool,
		search_threads: int,
		batch_size: int,
		message: String
) -> void:
	katago_embedded_benchmark_ = null
	set_katago_controls_enabled_(true)
	if not succeeded:
		var effective_message: String = message if not message.is_empty() \
			else tr("性能检测没有取得有效结果。")
		update_active_benchmark_status_(effective_message, kStatusErrorColor)
		set_katago_benchmark_window_state_(kBenchmarkStateFailed)
		return
	if katago_o3_validation_mode_:
		update_active_benchmark_status_(message, kStatusNeutralColor)
		set_katago_benchmark_window_state_(kBenchmarkStateIdle)
		return
	apply_katago_benchmark_result_(search_threads, batch_size)


func process_katago_benchmark_() -> void:
	read_katago_benchmark_output_()
	var pid: int = int(katago_benchmark_process_.get("pid", -1))
	if pid > 0 and OS.is_process_running(pid):
		return
	read_katago_benchmark_output_()
	finish_katago_benchmark_()


func read_katago_benchmark_output_() -> void:
	for key: String in ["stdio", "stderr"]:
		var pipe_value: Variant = katago_benchmark_process_.get(key)
		var pipe: FileAccess = pipe_value as FileAccess
		if pipe == null:
			continue
		var available_bytes: int = pipe.get_length()
		if available_bytes <= 0:
			continue
		var bytes: PackedByteArray = pipe.get_buffer(available_bytes)
		katago_benchmark_output_ += bytes.get_string_from_utf8()
		katago_benchmark_output_edit_.text = katago_benchmark_output_
		katago_benchmark_output_edit_.scroll_vertical = \
			katago_benchmark_output_edit_.get_line_count()


func finish_katago_benchmark_() -> void:
	var best_threads: int = find_best_katago_benchmark_threads_(
		katago_benchmark_output_
	)
	close_katago_benchmark_pipes_()
	katago_benchmark_process_.clear()
	set_process(false)
	set_katago_controls_enabled_(true)
	if best_threads <= 0:
		update_active_benchmark_status_(
			tr("性能检测没有取得有效结果"),
			kStatusErrorColor
		)
		if katago_benchmark_output_.is_empty():
			katago_benchmark_output_edit_.text = tr("性能检测没有取得有效结果。")
		set_katago_benchmark_window_state_(kBenchmarkStateFailed)
		return
	var minimum_batch_size: int = 2 if katago_benchmark_human_mode_ else 8
	var batch_size: int = maxi(
		minimum_batch_size, ceili(float(best_threads) / 2.0)
	)
	apply_katago_benchmark_result_(best_threads, batch_size)


func apply_katago_benchmark_result_(best_threads: int, batch_size: int) -> void:
	if katago_benchmark_human_mode_:
		pending_katago_human_benchmark_threads_ = best_threads
		pending_katago_human_benchmark_batch_size_ = batch_size
	else:
		katago_benchmark_previous_analysis_config_path_ = \
			selected_katago_analysis_config_path_()
		katago_analysis_config_path_.text = \
			SettingsStore.get_managed_katago_analysis_config_path()
		pending_katago_benchmark_threads_ = best_threads
		pending_katago_benchmark_batch_size_ = batch_size
	on_option_selected_(0)
	update_active_benchmark_status_(
		tr("检测完成：%d线程，批量%d；请选择应用或取消") \
			% [best_threads, batch_size],
		kStatusValidColor
	)
	set_katago_benchmark_window_state_(kBenchmarkStateSucceeded)


func update_active_benchmark_status_(message: String, color: Color) -> void:
	if katago_benchmark_human_mode_:
		update_katago_human_path_status_(message, color)
	else:
		update_katago_path_status_(message, color)


func find_best_katago_benchmark_threads_(output: String) -> int:
	var recommended_regex: RegEx = RegEx.new()
	var compile_error: Error = recommended_regex.compile(
		"numSearchThreads\\s*=\\s*(\\d+)\\s*:.*\\(recommended\\)"
	)
	if compile_error == OK:
		var recommendations: Array[RegExMatch] = \
			recommended_regex.search_all(output)
		if not recommendations.is_empty():
			return int(recommendations[-1].get_string(1))
	return find_best_threads_from_partial_benchmark_(output)


func find_best_threads_from_partial_benchmark_(output: String) -> int:
	var result_regex: RegEx = RegEx.new()
	var compile_error: Error = result_regex.compile(
		"numSearchThreads\\s*=\\s*(\\d+)\\s*:.*visits/s\\s*=\\s*([0-9.]+)"
	)
	if compile_error != OK:
		return 0
	var visits_per_second_by_threads: Dictionary = {}
	for result: RegExMatch in result_regex.search_all(output):
		var thread_count: int = int(result.get_string(1))
		var visits_per_second: float = float(result.get_string(2))
		if visits_per_second > 0.0:
			visits_per_second_by_threads[thread_count] = visits_per_second
	var best_threads: int = 0
	var best_score: float = -INF
	for thread_key: Variant in visits_per_second_by_threads:
		var thread_count: int = int(thread_key)
		var visits_per_second: float = float(
			visits_per_second_by_threads[thread_key]
		)
		var visits_per_move: float = \
			visits_per_second * kKatagoBenchmarkSecondsPerMove
		var thread_cost: float = float(thread_count) * 7.0 * pow(
			1600.0 / (800.0 + visits_per_move), 0.85
		)
		var score: float = 250.0 * log(visits_per_second) / log(2.0) \
			- thread_cost
		if score > best_score:
			best_score = score
			best_threads = thread_count
	return best_threads


func set_katago_benchmark_window_state_(state: int) -> void:
	katago_benchmark_state_ = state
	katago_benchmark_action_button_.theme_type_variation = \
		&"CafePrimaryButton" if state == kBenchmarkStateSucceeded \
		else &"CafeSecondaryButton"
	katago_benchmark_action_button_.custom_minimum_size.y = 44.0
	katago_benchmark_cancel_button_.theme_type_variation = &"CafeSecondaryButton"
	katago_benchmark_cancel_button_.custom_minimum_size.y = 44.0
	katago_benchmark_cancel_button_.visible = \
		katago_benchmark_state_ == kBenchmarkStateSucceeded
	match katago_benchmark_state_:
		kBenchmarkStateRunning:
			katago_benchmark_action_button_.text = tr("停止")
			katago_benchmark_action_button_.tooltip_text = tr("停止性能检测")
		kBenchmarkStateSucceeded:
			katago_benchmark_action_button_.text = tr("应用")
			katago_benchmark_action_button_.tooltip_text = tr("应用检测结果")
		kBenchmarkStateFailed:
			katago_benchmark_action_button_.text = tr("关闭")
			katago_benchmark_action_button_.tooltip_text = tr("关闭性能检测窗口")
		_:
			katago_benchmark_action_button_.text = tr("关闭")
			katago_benchmark_action_button_.tooltip_text = tr("关闭性能检测窗口")


func on_katago_benchmark_action_pressed_() -> void:
	match katago_benchmark_state_:
		kBenchmarkStateRunning:
			cancel_katago_benchmark_(true)
			close_katago_benchmark_window_()
		kBenchmarkStateSucceeded:
			apply_katago_benchmark_result_and_settings_()
		_:
			close_katago_benchmark_window_()


func apply_katago_benchmark_result_and_settings_() -> void:
	var human_mode: bool = katago_benchmark_human_mode_
	var analysis_config_path_was_managed: bool = \
		SettingsStore.get_katago_analysis_config_path() \
			== SettingsStore.get_managed_katago_analysis_config_path()
	on_confirm_pressed_()
	var result_still_pending: bool = pending_katago_benchmark_threads_ > 0
	if human_mode:
		result_still_pending = pending_katago_human_benchmark_threads_ > 0
	if result_still_pending:
		katago_benchmark_apply_error_.dialog_text = error_label_.text
		DialogLayoutManager.popup_centered(katago_benchmark_apply_error_, Vector2i(520, 190))
		return
	if not human_mode and analysis_config_path_was_managed:
		SettingsStore.notify_katago_analysis_config_changed()
	close_katago_benchmark_window_()


func on_katago_benchmark_cancel_pressed_() -> void:
	if katago_benchmark_state_ != kBenchmarkStateSucceeded:
		return
	DialogLayoutManager.popup_centered(katago_benchmark_cancel_confirmation_, Vector2i(560, 210))


func on_katago_benchmark_cancel_confirmed_() -> void:
	if katago_benchmark_human_mode_:
		pending_katago_human_benchmark_threads_ = 0
		pending_katago_human_benchmark_batch_size_ = 0
		refresh_katago_human_path_status_()
	else:
		pending_katago_benchmark_threads_ = 0
		pending_katago_benchmark_batch_size_ = 0
		katago_analysis_config_path_.text = \
			katago_benchmark_previous_analysis_config_path_
		refresh_katago_path_status_()
	on_option_selected_(0)
	close_katago_benchmark_window_()


func on_katago_benchmark_window_close_requested_() -> void:
	if katago_benchmark_state_ == kBenchmarkStateSucceeded:
		on_katago_benchmark_cancel_pressed_()
	else:
		on_katago_benchmark_action_pressed_()


func close_katago_benchmark_window_() -> void:
	katago_benchmark_cancel_confirmation_.hide()
	katago_benchmark_apply_error_.hide()
	katago_benchmark_window_.hide()
	katago_benchmark_state_ = kBenchmarkStateIdle
	katago_benchmark_previous_analysis_config_path_ = ""


func cancel_katago_benchmark_(show_canceled_status: bool = false) -> void:
	if katago_embedded_benchmark_ != null:
		var benchmark: KataGoEmbeddedBenchmark = katago_embedded_benchmark_
		katago_embedded_benchmark_ = null
		benchmark.cancel_benchmark()
		set_katago_controls_enabled_(true)
		if show_canceled_status:
			update_active_benchmark_status_(
				tr("已取消性能测试"), kStatusCanceledColor
			)
		return
	if katago_benchmark_process_.is_empty():
		return
	read_katago_benchmark_output_()
	var pid: int = int(katago_benchmark_process_.get("pid", -1))
	if pid > 0 and OS.is_process_running(pid):
		var _kill_error: Error = OS.kill(pid)
	close_katago_benchmark_pipes_()
	katago_benchmark_process_.clear()
	set_process(false)
	set_katago_controls_enabled_(true)
	if show_canceled_status:
		update_active_benchmark_status_(
			tr("已取消性能测试"), kStatusCanceledColor
		)


func close_katago_benchmark_pipes_() -> void:
	for key: String in ["stdio", "stderr"]:
		var pipe_value: Variant = katago_benchmark_process_.get(key)
		var pipe: FileAccess = pipe_value as FileAccess
		if pipe != null:
			pipe.close()


func close_katago_test_pipes_() -> void:
	for key: String in ["stdio", "stderr"]:
		var pipe_value: Variant = katago_test_process_.get(key)
		var pipe: FileAccess = pipe_value as FileAccess
		if pipe != null:
			pipe.close()


func set_katago_controls_enabled_(enabled: bool) -> void:
	settings_button_.disabled = not enabled
	language_option_.disabled = not enabled
	horizontal_safe_margin_.editable = enabled
	board_width_percentage_.editable = enabled
	large_ui_.disabled = not enabled
	large_ui_multiplier_.editable = enabled
	board_option_.disabled = not enabled
	stone_option_.disabled = not enabled
	one_move_.disabled = not enabled
	ten_moves_.disabled = not enabled
	all_moves_.disabled = not enabled
	custom_moves_.disabled = not enabled
	custom_move_count_.editable = enabled and custom_moves_.button_pressed
	absolute_move_numbers_.disabled = not enabled
	playback_interval_seconds_.editable = enabled
	stone_sound_volume_.editable = enabled
	move_confirmation_.disabled = not enabled
	update_move_confirmation_method_enabled_(enabled)
	pptx_image_format_.disabled = not enabled
	pptx_board_coordinates_.disabled = not enabled
	var desktop_paths_enabled: bool = enabled and not OS.has_feature("mobile")
	var mobile_model_enabled: bool = enabled and OS.get_name() in ["Android", "iOS"]
	katago_executable_path_.editable = desktop_paths_enabled
	katago_model_path_.editable = desktop_paths_enabled
	katago_human_model_path_.editable = desktop_paths_enabled
	katago_human_max_visits_.editable = enabled
	katago_human_resign_suggestion_.disabled = not enabled
	katago_analysis_config_path_.editable = desktop_paths_enabled
	katago_executable_browse_.disabled = not desktop_paths_enabled
	katago_model_browse_.disabled = \
		not desktop_paths_enabled and not mobile_model_enabled
	katago_model_use_builtin_.disabled = not enabled or OS.get_name() not in ["Android", "iOS"]
	katago_human_model_browse_.disabled = \
		not desktop_paths_enabled and not mobile_model_enabled
	katago_analysis_config_browse_.disabled = not desktop_paths_enabled
	katago_o3_optimize_.disabled = not enabled
	katago_o3_profile_.disabled = not enabled
	katago_o3_validation_button_.disabled = not enabled
	katago_max_visits_.editable = enabled
	katago_territory_visits_.editable = enabled
	katago_report_interval_seconds_.editable = enabled
	katago_hover_preview_.disabled = not enabled
	katago_hover_interval_.editable = enabled
	katago_analysis_pv_length_.editable = enabled
	katago_extra_board_candidates_.editable = enabled
	katago_primary_candidate_opacity_.editable = enabled
	katago_extra_candidate_opacity_.editable = enabled
	katago_show_score_lead_.disabled = not enabled
	update_katago_show_score_lead_on_board_enabled_(enabled)
	katago_game_analysis_visits_.editable = enabled
	katago_test_button_.disabled = not desktop_paths_enabled
	katago_benchmark_button_.disabled = not enabled
	katago_human_benchmark_button_.disabled = not enabled
	close_button_.disabled = not enabled
	confirm_button_.disabled = not enabled
	restore_button_.disabled = not enabled
	cancel_button_.disabled = not enabled
	action_bar_.visible = enabled and has_staged_changes_()


func is_katago_benchmark_running_() -> bool:
	return katago_embedded_benchmark_ != null \
		or not katago_benchmark_process_.is_empty()


func _exit_tree() -> void:
	cancel_katago_test_()
	cancel_katago_benchmark_()
