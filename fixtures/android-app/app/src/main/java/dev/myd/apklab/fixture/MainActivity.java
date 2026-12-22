package dev.myd.apklab.fixture;

import android.app.Activity;
import android.os.Bundle;
import android.widget.TextView;

public final class MainActivity extends Activity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        TextView view = new TextView(this);
        view.setText(R.string.fixture_message);
        view.setTextSize(20);
        view.setPadding(32, 32, 32, 32);
        setContentView(view);
    }
}
