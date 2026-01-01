package com.Admin.listener;

import javax.servlet.annotation.WebListener;
import javax.servlet.http.*;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.ConcurrentHashMap;
import java.util.Set;
@WebListener
public class ActiveUserListener implements HttpSessionListener {

    private static AtomicInteger activeUsers = new AtomicInteger();
    private static Set<String> activeUsernames = ConcurrentHashMap.newKeySet();

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        // Do nothing here
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        HttpSession session = se.getSession();
        Boolean counted = (Boolean) session.getAttribute("activeUserCounted");
        String username = (String) session.getAttribute("username");

        if (counted != null && counted) {
            activeUsers.decrementAndGet();
            if (username != null) activeUsernames.remove(username);
        }
    }

    public static void increment(String username) {
        if (username != null && !activeUsernames.contains(username)) {
            activeUsers.incrementAndGet();
            activeUsernames.add(username);
        }
    }

    public static int getActiveUsers() {
        return activeUsers.get();
    }

    public static Set<String> getActiveUsernames() {
        return activeUsernames;
    }
}
