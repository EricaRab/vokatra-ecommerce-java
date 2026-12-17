package product;
public class Category
{
    int id_category ;
	String category_name;

    public Category()
    {

    }

    public Category(int id, String name)
    {
        this.id_category= id;
        this.category_name= name;
    }

    //getters and setter
    public int get_id_category()
    {
        return this.id_category;
    }

    public String get_cat_name()
    {
        return this.category_name;
    }
}