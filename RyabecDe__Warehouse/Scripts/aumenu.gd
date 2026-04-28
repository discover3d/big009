extends Control

func _ready():
	var path = OS.get_executable_path()
	var last_slash_index = null
	for i in range(len(path)):
		if path[i] == "/":
			last_slash_index = i
	var result =""
	for i in range(len(path)):
		result+=path[i]
		if i==last_slash_index:
			break
	path = result
	var users_dir = DirAccess.open(path)
	if not users_dir.dir_exists("Users"):
		users_dir.make_dir("Users")
	var products_dir = DirAccess.open(path)
	if not products_dir.dir_exists("Products"):
		products_dir.make_dir("Products")
	ResourceSaver.save(createuser("Дмитрий"
		,"Рощин"
		,"Алексеевич"
		,"+380964218732"
		,"dimitriy1998@gmail.com"
		,"diman1998"
		,"123321"
		,"Buyer"),path+"Users/diman1998.tres")
	ResourceSaver.save(createproduct("Бумага А3 (500 шт)"
		,600
		,"Inrox"
		,"Канцтовары"
		,0),path+"Products/0.tres")

func createuser(pername,surname,fatherhood, telephone, email, login, password, role):
	var Person = Autorized.new()
	Person.Name = pername
	Person.Surname = surname
	Person.Fatherhood = fatherhood
	Person.Telephone = telephone
	Person.Email = email
	Person.Login = login
	Person.Password = password
	Person.Role = role
	return Person

func createproduct(name, price, producer, category, id):
	var product = Product.new()
	product.Name = name
	product.Price = price
	product.Producer = producer
	product.Category = category
	product.id = id
	return product
