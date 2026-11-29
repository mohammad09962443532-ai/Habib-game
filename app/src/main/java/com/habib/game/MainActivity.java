package com.habib.game;

import android.app.Activity;
import android.os.Bundle;
import android.os.Handler;
import android.graphics.*;
import android.view.*;
import android.animation.ValueAnimator;

public class MainActivity extends Activity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        getWindow().getDecorView().setSystemUiVisibility(
            View.SYSTEM_UI_FLAG_FULLSCREEN |
            View.SYSTEM_UI_FLAG_HIDE_NAVIGATION |
            View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY |
            View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN |
            View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION |
            View.SYSTEM_UI_FLAG_LAYOUT_STABLE
        );

        setContentView(new SplashScreen());

        new Handler().postDelayed(() -> {
            setContentView(new MainMenu());
        }, 3500);
    }

    class SplashScreen extends View {

        Paint p = new Paint(3);
        float alpha = 0;

        SplashScreen() {
            super(MainActivity.this);

            ValueAnimator animator = ValueAnimator.ofFloat(0, 1);
            animator.setDuration(2500);
            animator.addUpdateListener(a -> {
                alpha = (float) a.getAnimatedValue();
                invalidate();
            });
            animator.start();
        }

        @Override
        protected void onDraw(Canvas c) {
            super.onDraw(c);

            float w = getWidth();
            float h = getHeight();
            float cx = w / 2;
            float cy = h / 2;

            p.setShader(new LinearGradient(
                0, 0, w, h,
                new int[]{
                    Color.rgb(5, 9, 17),
                    Color.rgb(24, 27, 32),
                    Color.rgb(7, 9, 14)
                },
                null, Shader.TileMode.CLAMP
            ));
            c.drawRect(0, 0, w, h, p);
            p.setShader(null);

            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(2);
            p.setColor(Color.rgb(151, 112, 42));
            c.drawRect(25, 25, w-25, h-25, p);
            p.setStyle(Paint.Style.FILL);

            p.setTextAlign(Paint.Align.CENTER);
            p.setTypeface(Typeface.create("serif", Typeface.BOLD));
            p.setTextSize(Math.min(w * 0.105f, h * 0.23f));
            p.setAlpha((int)(255 * alpha));
            p.setShadowLayer(22, 0, 3, Color.rgb(190, 133, 35));

            p.setShader(new LinearGradient(
                0, cy-70, 0, cy+70,
                new int[]{
                    Color.rgb(255, 238, 173),
                    Color.rgb(220, 167, 70),
                    Color.rgb(130, 83, 25)
                },
                null, Shader.TileMode.CLAMP
            ));

            c.drawText("اقوام جمالی", cx, cy + 20, p);

            p.clearShadowLayer();
            p.setShader(null);
            p.setTextSize(h * 0.035f);
            p.setColor(Color.rgb(190, 177, 146));
            c.drawText("A NEW ADVENTURE", cx, cy + 85, p);
        }
    }

    class MainMenu extends View {

        Paint p = new Paint(3);

        MainMenu() {
            super(MainActivity.this);
        }

        @Override
        protected void onDraw(Canvas c) {
            super.onDraw(c);

            float w = getWidth();
            float h = getHeight();

            p.setShader(new LinearGradient(
                0, 0, w, h,
                Color.rgb(7, 10, 17),
                Color.rgb(30, 28, 23),
                Shader.TileMode.CLAMP
            ));
            c.drawRect(0, 0, w, h, p);
            p.setShader(null);

            p.setTextAlign(Paint.Align.CENTER);
            p.setTypeface(Typeface.DEFAULT_BOLD);
            p.setTextSize(h * 0.09f);
            p.setColor(Color.rgb(232, 190, 102));
            c.drawText("اقوام جمالی", w/2, h*0.28f, p);

            p.setTextSize(h * 0.045f);
            p.setColor(Color.WHITE);
            c.drawText("به بازی خوش آمدید", w/2, h*0.43f, p);

            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(2);
            p.setColor(Color.rgb(201, 153, 66));
            c.drawRoundRect(
                w*0.35f, h*0.58f,
                w*0.65f, h*0.75f,
                15, 15, p
            );

            p.setStyle(Paint.Style.FILL);
            p.setTextSize(h*0.055f);
            c.drawText("شروع بازی", w/2, h*0.69f, p);
        }
    }
}
