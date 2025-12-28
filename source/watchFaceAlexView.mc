import Toybox.Application;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;
import Toybox.Timer;

class watchFaceAlexView extends WatchUi.WatchFace {
    
    var updateTimer as Timer.Timer?;

    function initialize() {
        WatchFace.initialize();
    }

    // Load your resources here
    function onLayout(dc as Dc) as Void {
        setLayout(Rez.Layouts.WatchFace(dc));
    }

    // Called when this View is brought to the foreground. Restore
    // the state of this View and prepare it to be shown. This includes
    // loading resources into memory.
    function onShow() as Void {
        // Start a timer to update the view every second
        updateTimer = new Timer.Timer();
        updateTimer.start(method(:updateTime), 1000, true); // Update every 1 second
    }

    // Update the view
    function onUpdate(dc as Dc) as Void {
        updateTime();
        View.onUpdate(dc);
    }
    
    // Method to update the time
    function updateTime() as Void {
        // Get the current time
        var clockTime = System.getClockTime();
        var hours = clockTime.hour;
        var minutes = clockTime.min;
        var seconds = clockTime.sec;
        
        // Format the time string (HH:MM:SS)
        var timeString = Lang.format("$1$:$2$:$3$", [hours.format("%02d"), minutes.format("%02d"), seconds.format("%02d")]);

        // Find the TimeLabel and update it
        var timeLabel = View.findDrawableById("TimeLabel") as WatchUi.Text;
        if (timeLabel != null) {
            timeLabel.setText(timeString);
        }
        
        // Request a screen update
        WatchUi.requestUpdate();
    }

    // Called when this View is removed from the screen. Save the
    // state of this View here. This includes freeing resources from
    // memory.
    function onHide() as Void {
        // Stop the timer
        if (updateTimer != null) {
            updateTimer.stop();
            updateTimer = null;
        }
    }

    // The user has just looked at their watch. Timers and animations may be started here.
    function onExitSleep() as Void {
        // Restart the timer when exiting sleep
        if (updateTimer == null) {
            updateTimer = new Timer.Timer();
            updateTimer.start(method(:updateTime), 1000, true); // Update every second
        }
    }

    // Terminate any active timers and prepare for slow updates.
    function onEnterSleep() as Void {
        // Stop the timer when entering sleep
        if (updateTimer != null) {
            updateTimer.stop();
            updateTimer = null;
        }
    }

}
