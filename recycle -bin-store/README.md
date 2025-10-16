# 🌱 Recycle Bin Sorter Website

A Java-based web application that helps users learn and simulate sorting recyclables into the correct categories (Plastic, Metal, Paper, Glass, Organic).

## 📋 Features

- Interactive waste sorting simulation
- Educational content about recycling categories
- Visual feedback for correct/incorrect sorting
- Clean, responsive UI

## 🛠️ Technology Stack

- **Backend**: Java (Servlets)
- **Frontend**: JSP, HTML, CSS, JavaScript
- **Server**: Apache Tomcat 9.x or higher
- **Build Tool**: Maven (optional) or manual compilation

## 📁 Project Structure

```
RecycleBinSorter/
│
├── src/
│   └── com/recycle/servlet/
│       ├── SorterServlet.java
│       └── Item.java
│
├── WebContent/
│   ├── index.jsp
│   ├── result.jsp
│   ├── styles.css
│   └── images/
│
├── WEB-INF/
│   ├── web.xml
│   └── lib/
│
└── README.md
```

## 🚀 How to Run

### Prerequisites
- JDK 8 or higher installed
- Apache Tomcat 9.x or higher installed
- JAVA_HOME environment variable set

### Steps

1. **Compile Java Files**
   ```bash
   javac -d WebContent/WEB-INF/classes src/com/recycle/servlet/*.java
   ```

2. **Deploy to Tomcat**
   - Copy the entire project folder to Tomcat's `webapps` directory
   - OR create a WAR file and deploy it

3. **Start Tomcat Server**
   - Windows: Run `<TOMCAT_HOME>/bin/startup.bat`
   - Linux/Mac: Run `<TOMCAT_HOME>/bin/startup.sh`

4. **Access the Application**
   - Open browser and navigate to: `http://localhost:8080/RecycleBinSorter/`

## 🎮 How to Use

1. Open the application in your browser
2. View the list of waste items
3. Select the appropriate recycling category for each item
4. Submit your answer
5. Get instant feedback on whether you sorted correctly!

## 📦 Recycling Categories

- **Plastic**: Bottles, containers, packaging
- **Metal**: Cans, foil, metal containers
- **Paper**: Newspapers, cardboard, office paper
- **Glass**: Bottles, jars
- **Organic**: Food waste, yard waste

## 🔧 Configuration

Edit `WEB-INF/web.xml` to modify servlet mappings and application settings.

## 📝 Future Enhancements

- Database integration (MySQL) for tracking user progress
- User authentication and scoring system
- More waste items and categories
- Gamification with points and badges
- Mobile-responsive design improvements

## 📄 License

Open source - feel free to use and modify for educational purposes!
