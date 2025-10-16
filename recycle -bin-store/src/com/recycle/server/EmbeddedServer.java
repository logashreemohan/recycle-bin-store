package com.recycle.server;

import org.apache.catalina.Context;
import org.apache.catalina.LifecycleException;
import org.apache.catalina.startup.Tomcat;

import java.io.File;

/**
 * Embedded Tomcat server to run the Recycle Bin Sorter application
 */
public class EmbeddedServer {
    
    public static void main(String[] args) throws LifecycleException {
        System.out.println("========================================");
        System.out.println("  Starting Recycle Bin Sorter Server");
        System.out.println("========================================");
        
        // Create Tomcat instance
        Tomcat tomcat = new Tomcat();
        tomcat.setPort(8080);
        tomcat.setHostname("localhost");
        
        // Get the current directory
        String webappDirLocation = "WebContent/";
        Context context = tomcat.addWebapp("/RecycleBinSorter", new File(webappDirLocation).getAbsolutePath());
        
        System.out.println("Deploying application from: " + new File(webappDirLocation).getAbsolutePath());
        
        // Start server
        tomcat.start();
        
        System.out.println("\n✓ Server started successfully!");
        System.out.println("========================================");
        System.out.println("  Application is running at:");
        System.out.println("  http://localhost:8080/RecycleBinSorter/");
        System.out.println("========================================");
        System.out.println("\nPress Ctrl+C to stop the server...\n");
        
        tomcat.getServer().await();
    }
}
