package eg.com.gps.elmoasser.el_moasser_app

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Build
import android.widget.RemoteViews

/**
 * Implementation of App Widget functionality.
 */
class MyWidgetHome : AppWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        // There may be multiple widgets active, so update all of them
        for (appWidgetId in appWidgetIds) {
            updateAppWidget(context, appWidgetManager, appWidgetId)
        }
    }

    override fun onEnabled(context: Context) {
        // Enter relevant functionality for when the first widget is created
    }

    override fun onDisabled(context: Context) {
        // Enter relevant functionality for when the last widget is disabled
    }
}

internal fun updateAppWidget(
    context: Context,
    appWidgetManager: AppWidgetManager,
    appWidgetId: Int
) {
    // Construct the RemoteViews object with your new layout
    val views = RemoteViews(context.packageName, R.layout.widget_logged_in)

    // Set any dynamic text or other views here
    views.setTextViewText(R.id.title_text, "استكمال ما تركته")
    views.setTextViewText(R.id.subtitle_text, "اللغة العربية · قصة طه حسين\nالباب الأول")

    // Create an Intent using the package and explicitly defining the activity
    val packageName = context.packageName
    val intent = Intent().apply {
        component = ComponentName(packageName, "$packageName.MainActivity")
        // Define the route you want to navigate to
        putExtra("route", "/homeScreen")
        // Make sure we're starting a new instance
        addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK)
    }

    // Create a PendingIntent to launch when the widget is clicked
    val pendingFlags = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
    } else {
        PendingIntent.FLAG_UPDATE_CURRENT
    }

    val pendingIntent = PendingIntent.getActivity(
        context,
        0,
        intent,
        pendingFlags
    )

    // Add the click handler to the entire widget layout
    views.setOnClickPendingIntent(R.id.widget_root, pendingIntent)

    // Instruct the widget manager to update the widget
    appWidgetManager.updateAppWidget(appWidgetId, views)
}