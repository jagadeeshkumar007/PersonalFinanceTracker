package com.pft.config;

import org.slf4j.LoggerFactory;

import ch.qos.logback.classic.Level;
import ch.qos.logback.classic.Logger;
import ch.qos.logback.classic.LoggerContext;
import ch.qos.logback.classic.encoder.PatternLayoutEncoder;
import ch.qos.logback.classic.spi.ILoggingEvent;
import ch.qos.logback.core.ConsoleAppender;
import ch.qos.logback.core.FileAppender;
import jakarta.annotation.PostConstruct;

public class LogConfig {

	@PostConstruct
	public void setup() {
		LoggerContext context = (LoggerContext) LoggerFactory.getILoggerFactory();
		context.reset(); // clear default config

		// Encoder for both console and file
		PatternLayoutEncoder encoder = new PatternLayoutEncoder();
		encoder.setContext(context);
		encoder.setPattern("%d{yyyy-MM-dd HH:mm:ss} [%thread] %-5level %logger{36} - %msg%n");
		encoder.start();

		// Console Appender
		ConsoleAppender<ILoggingEvent> consoleAppender = new ConsoleAppender<>();
		consoleAppender.setContext(context);
		consoleAppender.setEncoder(encoder);
		consoleAppender.start();

		// File Appender
		FileAppender<ILoggingEvent> fileAppender = new FileAppender<>();
		fileAppender.setContext(context);
		fileAppender.setFile("D:/Team5/logs/app.log");
		fileAppender.setEncoder(encoder);
		fileAppender.setAppend(true);
		fileAppender.start();

		// Set Root Logger
		ch.qos.logback.classic.Logger rootLogger = context.getLogger(Logger.ROOT_LOGGER_NAME);
		rootLogger.setLevel(Level.INFO);
		rootLogger.addAppender(consoleAppender);
		rootLogger.addAppender(fileAppender);
	}
}
