extends Node3D

var avatar: Node3D
var selected := "male"
var status_label: Label

func _ready():
    create_world()
    create_interface()
    load_character("male")

func create_world():
    var world = WorldEnvironment.new()
    var env = Environment.new()
    env.background_mode = Environment.BG_COLOR
    env.background_color = Color("#101820")
    env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    env.ambient_light_color = Color("#a7b3c4")
    env.ambient_light_energy = 0.65
    world.environment = env
    add_child(world)

    var camera = Camera3D.new()
    camera.position = Vector3(0, 1.55, 4.5)
    camera.current = true
    add_child(camera)
    camera.look_at(Vector3(0, 1, 0))

    var light = DirectionalLight3D.new()
    light.rotation_degrees = Vector3(-35, -25, 0)
    light.light_energy = 1.4
    light.shadow_enabled = true
    add_child(light)

    var fill = OmniLight3D.new()
    fill.position = Vector3(2, 3, 2)
    fill.light_energy = 1.0
    fill.omni_range = 8
    add_child(fill)

    var floor = MeshInstance3D.new()
    var plane = PlaneMesh.new()
    plane.size = Vector2(30, 30)
    floor.mesh = plane

    var floor_mat = StandardMaterial3D.new()
    floor_mat.albedo_color = Color("#202a31")
    floor_mat.roughness = 0.85
    floor.material_override = floor_mat
    floor.position.y = -0.06
    add_child(floor)

    var platform = MeshInstance3D.new()
    var cylinder = CylinderMesh.new()
    cylinder.top_radius = 0.85
    cylinder.bottom_radius = 0.95
    cylinder.height = 0.15
    platform.mesh = cylinder
    platform.position.y = 0.02

    var gold = StandardMaterial3D.new()
    gold.albedo_color = Color("#9b7135")
    gold.metallic = 0.65
    gold.roughness = 0.3
    platform.material_override = gold
    add_child(platform)

func create_interface():
    var layer = CanvasLayer.new()
    add_child(layer)

    var root = Control.new()
    root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    layer.add_child(root)

    var title = Label.new()
    title.text = "اقوام جمالی"
    title.position = Vector2(0, 25)
    title.size = Vector2(1280, 65)
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.add_theme_font_size_override("font_size", 42)
    title.add_theme_color_override("font_color", Color("#e9c17a"))
    root.add_child(title)

    status_label = Label.new()
    status_label.position = Vector2(0, 95)
    status_label.size = Vector2(1280, 40)
    status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    status_label.add_theme_font_size_override("font_size", 21)
    status_label.add_theme_color_override("font_color", Color.WHITE)
    root.add_child(status_label)

    var buttons = HBoxContainer.new()
    buttons.position = Vector2(330, 590)
    buttons.size = Vector2(620, 75)
    buttons.add_theme_constant_override("separation", 18)
    root.add_child(buttons)

    var male = make_button("شخصیت مرد")
    male.pressed.connect(func(): load_character("male"))
    buttons.add_child(male)

    var female = make_button("شخصیت زن")
    female.pressed.connect(func(): load_character("female"))
    buttons.add_child(female)

    var confirm = make_button("تأیید انتخاب")
    confirm.pressed.connect(save_selection)
    buttons.add_child(confirm)

func make_button(text_value: String) -> Button:
    var b = Button.new()
    b.text = text_value
    b.custom_minimum_size = Vector2(185, 65)
    b.add_theme_font_size_override("font_size", 21)
    return b

func load_character(kind: String):
    selected = kind

    if is_instance_valid(avatar):
        avatar.queue_free()
        avatar = null

    var path = "res://assets/characters/" + kind + ".glb"

    if not ResourceLoader.exists(path):
        status_label.text = "فایل مدل سه‌بعدی هنوز وارد نشده است"
        return

    var packed = load(path) as PackedScene
    if packed == null:
        status_label.text = "خطا در بارگذاری مدل"
        return

    avatar = packed.instantiate() as Node3D

    if avatar == null:
        status_label.text = "ساختار مدل قابل قبول نیست"
        return

    add_child(avatar)
    avatar.position = Vector3.ZERO
    avatar.rotation.y = 0

    var anim = avatar.find_child("AnimationPlayer", true, false)
    if anim is AnimationPlayer:
        for animation_name in anim.get_animation_list():
            if "idle" in animation_name.to_lower():
                anim.play(animation_name)
                break

    status_label.text = "شخصیت انتخابی: " + ("مرد" if kind == "male" else "زن")

func _input(event):
    if event is InputEventScreenDrag and is_instance_valid(avatar):
        avatar.rotate_y(-event.relative.x * 0.008)
    elif event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
        if is_instance_valid(avatar):
            avatar.rotate_y(-event.relative.x * 0.008)

func save_selection():
    if not is_instance_valid(avatar):
        status_label.text = "ابتدا باید مدل شخصیت وارد شود"
        return

    var file = ConfigFile.new()
    file.set_value("player", "character", selected)
    file.save("user://player.cfg")
    status_label.text = "شخصیت انتخاب شد"
