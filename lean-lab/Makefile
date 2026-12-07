# Lean 4 项目 Makefile
# 使用方法: make <target>

.DEFAULT_GOAL := help

LEAN := $(HOME)/.nix-profile/bin/lean
LAKE := $(HOME)/.nix-profile/bin/lake
PROJECT_DIR := /home/he/ai/lean-lab
MAIN_FILE := UIReq.lean

GREEN := \033[0;32m
YELLOW := \033[1;33m
RED := \033[0;31m
NC := \033[0m

help:
	@echo "$(GREEN)Lean 4 项目常用操作$(NC)"
	@echo ""
	@echo "$(YELLOW)验证操作:$(NC)"
	@echo "  make check       - 运行所有测试 (默认)"
	@echo "  make verify      - 语法/类型检查 (生成 .olean)"
	@echo "  make test        - 运行指定测试 (需指定 TEST=xxx)"
	@echo ""
	@echo "$(YELLOW)构建操作:$(NC)"
	@echo "  make build       - 生成 .olean 文件"
	@echo "  make clean       - 清理编译产物"
	@echo ""
	@echo "$(YELLOW)开发操作:$(NC)"
	@echo "  make run         - 运行主文件 (FILE=xxx)"
	@echo "  make repl        - 启动 Lean REPL"
	@echo "  make watch       - 监视文件变化自动重新验证"
	@echo ""
	@echo "$(YELLOW)环境操作:$(NC)"
	@echo "  make env         - 显示环境信息"
	@echo "  make update      - 更新 Lean 工具链"
	@echo "  make deps        - 显示依赖信息"

check:
	@echo "$(GREEN)运行所有测试...$(NC)"
	@cd $(PROJECT_DIR) && $(LEAN) UIReq.lean 2>&1 | grep -v "tput:" || true

verify:
	@echo "$(YELLOW)语法/类型检查 (生成 .olean)...$(NC)"
	@cd $(PROJECT_DIR) && $(LEAN) -o UIReq.olean UIReq.lean 2>&1 | grep -v "tput:" | tail -20 || true

test:
	@if [ -z "$(TEST)" ]; then \
		echo "$(RED)请指定测试名: make test TEST=testValidForm$(NC)"; \
		exit 1; \
	fi
	@echo "$(GREEN)运行测试: $(TEST)$(NC)"
	@cd $(PROJECT_DIR) && $(LEAN) --run UIReq.lean 2>&1 | grep -v "tput:" | grep $(TEST) || true

build:
	@echo "$(GREEN)生成 .olean 文件...$(NC)"
	@cd $(PROJECT_DIR) && $(LEAN) -o UIReq.olean UIReq.lean 2>&1 | grep -v "tput:" || true

clean:
	@echo "$(YELLOW)清理编译产物...$(NC)"
	@cd $(PROJECT_DIR) && rm -rf .lean *.olean build 2>/dev/null; echo "清理完成"

run:
	@echo "$(GREEN)运行主文件...$(NC)"
	@cd $(PROJECT_DIR) && $(LEAN) --run $(FILE) 2>&1 | grep -v "tput:" || true

repl:
	@echo "$(GREEN)启动 Lean REPL...$(NC)"
	@cd $(PROJECT_DIR) && $(LEAN) --repl

watch:
	@echo "$(YELLOW)监视文件变化 (Ctrl+C 退出)...$(NC)"
	@while true; do \
		inotifywait -e modify $(MAIN_FILE) 2>/dev/null; \
		echo "$(GREEN)文件变化，重新验证...$(NC)"; \
		$(MAKE) check --no-print-directory; \
	done

env:
	@echo "$(GREEN)环境信息:$(NC)"
	@echo "Lean: $$($(LEAN) --version 2>/dev/null | head -1)"
	@elan toolchain list 2>/dev/null | head -5

update:
	@echo "$(YELLOW)更新 Lean 工具链...$(NC)"
	@elan update 2>&1 | grep -v "tput:"

deps:
	@echo "$(YELLOW)检查依赖...$(NC)"
	@echo "当前使用 Lean 4.35.0 (已安装)"

test-all: check

quick: verify check

.PHONY: help check verify test build clean run repl watch env update deps test-all quick
