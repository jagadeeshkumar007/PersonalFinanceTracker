package com.pft.aspect;

import java.util.Arrays;

import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.AfterReturning;
import org.aspectj.lang.annotation.AfterThrowing;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;
import org.aspectj.lang.annotation.Pointcut;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

@Aspect
@Component
public class LoggingAspect {

	private static final Logger logger = LoggerFactory.getLogger(LoggingAspect.class);

	@Pointcut("within(com.pft.controller..*)")
	public void controllerMethods() {
	}

	@Pointcut("within(com.pft.service..*) || within(com.pft.dao..*)")
	public void applicationPackages() {
	}

	@Before("controllerMethods() || applicationPackages()")
	public void logBefore(JoinPoint joinPoint) {
		logger.info("Before: {}() - args: {}", joinPoint.getSignature().getName(),
				Arrays.toString(joinPoint.getArgs()));
	}

	@AfterReturning(pointcut = "controllerMethods() || applicationPackages()", returning = "result")
	public void logAfterReturning(JoinPoint joinPoint, Object result) {
		logger.info("After Returning: {}() - returned: {}", joinPoint.getSignature().getName(), result);
	}

	@AfterThrowing(pointcut = "controllerMethods() || applicationPackages()", throwing = "error")
	public void logAfterThrowing(JoinPoint joinPoint, Throwable error) {
		logger.error("Exception in {}() - cause: {}", joinPoint.getSignature().getName(), error.getMessage(), error);
	}

	@Around("controllerMethods() || applicationPackages()")
	public Object logExecutionTime(ProceedingJoinPoint joinPoint) throws Throwable {
		long start = System.currentTimeMillis();
		Object result = joinPoint.proceed();
		long duration = System.currentTimeMillis() - start;
		logger.info("Execution time: {}() - {} ms", joinPoint.getSignature().getName(), duration);
		return result;
	}
}
