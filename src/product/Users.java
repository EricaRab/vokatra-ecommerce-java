package product;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class Users {

    int id_user;
    String first_name;
    String last_name;
    String gender;
    String birthdate;
    String user_name;
    String mail;
    String password;
    String phone;
    String address;
    int state;

    public int get_id_user() {
        return this.id_user;
    }

    public void set_id_user(int id) {
        this.id_user = id;
    }

    public String get_first_name() {
        return this.first_name;
    }

    public void set_first_name(String firstname) {
        this.first_name = firstname;
    }

    public String get_last_name() {
        return this.last_name;
    }

    public void set_last_name(String last_name) {
        this.last_name = last_name;
    }

    public String get_gender() {
        return this.gender;
    }

    public void set_gender(String gender) {
        this.gender = gender;
    }

    public String get_birthdate() {
        return this.birthdate;
    }

    public void set_birthdate(String bd) {
        this.birthdate = bd;
    }

    public String get_user_name() {
        return this.user_name;
    }

    public void set_user_name(String user_name) {
        this.user_name = user_name;
    }

    public String get_mail() {
        return this.mail;
    }

    public void set_mail(String mail) {
        this.mail = mail;
    }

    public String get_password() {
        return this.password;
    }

    public void set_password(String pw) {
        this.password = pw;
    }

    public String get_phone() {
        return this.phone;
    }

    public void set_phone(String phone) {
        this.phone = phone;
    }

    public String get_address() {
        return this.address;
    }

    public void set_address(String address) {
        this.address = address;
    }

    public int get_state() {
        return this.state;
    }

    public void set_state(int state) {
        this.state = state;
    }

    public Users() {
    }

    public Users(int id, String fn, String ln, String gender, String bd, String un, String mail,
                 String pw, String pn, String add, int state) {
        set_id_user(id);
        set_first_name(fn);
        set_last_name(ln);
        set_gender(gender);
        set_birthdate(bd);
        set_user_name(un);
        set_mail(mail);
        set_password(pw);
        set_phone(pn);
        set_address(add);
        set_state(state);
    }

    /**
     * Ajoute un utilisateur. Le mot de passe est haché (PBKDF2) avant l'insertion.
     */
    public void add_user(String firstName, String lastName, String gender, String birthdate,
                         String username, String email, String phoneNumber, String password,
                         String address) throws Exception {
        String query = "INSERT INTO users "
            + "(first_name, last_name, gender, birthdate, user_name, mail, password, phone, address, state) "
            + "VALUES (?, ?, ?, ?::date, ?, ?, ?, ?, ?, 0)";

        Connect connect = new Connect();
        try (Connection conn = connect.connection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, firstName);
            stmt.setString(2, lastName);
            stmt.setString(3, gender);
            stmt.setString(4, birthdate);
            stmt.setString(5, username);
            stmt.setString(6, email);
            stmt.setString(7, PasswordUtil.hash(password));
            stmt.setString(8, phoneNumber);
            stmt.setString(9, address);
            stmt.executeUpdate();
        }
    }

    /**
     * Vérifie l'e-mail et le mot de passe, puis marque l'utilisateur comme connecté.
     */
    public Boolean connect_user(String email, String password) throws Exception {
        String select = "SELECT id_user, password FROM users WHERE mail = ?";

        Connect connect = new Connect();
        try (Connection conn = connect.connection();
             PreparedStatement stmt = conn.prepareStatement(select)) {
            stmt.setString(1, email);
            try (ResultSet rs = stmt.executeQuery()) {
                if (!rs.next() || !PasswordUtil.verify(password, rs.getString("password"))) {
                    return false;
                }
                int userId = rs.getInt("id_user");

                try (PreparedStatement update = conn.prepareStatement(
                        "UPDATE users SET state = 1 WHERE id_user = ?")) {
                    update.setInt(1, userId);
                    update.executeUpdate();
                }
                return true;
            }
        }
    }

    /**
     * Récupère les informations d'un utilisateur à partir de son e-mail.
     */
    public Users get_user(String email) throws Exception {
        Users user = null;
        String query = "SELECT * FROM users WHERE mail = ?";

        Connect connect = new Connect();
        try (Connection conn = connect.connection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, email);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    id_user = rs.getInt("id_user");
                    first_name = rs.getString("first_name");
                    last_name = rs.getString("last_name");
                    gender = rs.getString("gender");
                    birthdate = rs.getString("birthdate");
                    user_name = rs.getString("user_name");
                    mail = rs.getString("mail");
                    password = rs.getString("password");
                    phone = rs.getString("phone");
                    address = rs.getString("address");
                    state = rs.getInt("state");
                    user = new Users(id_user, first_name, last_name, gender, birthdate,
                        user_name, mail, password, phone, address, state);
                }
            }
        }
        return user;
    }
}
