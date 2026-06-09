package model;

public class Notice {

    private int id;
    private String title;
    private String description;
    private String googleFormLink;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
    
    public String getGoogleFormLink() {
    return googleFormLink;
}
    
    public void setGoogleFormLink(String googleFormLink) {
    this.googleFormLink = googleFormLink;
}
}