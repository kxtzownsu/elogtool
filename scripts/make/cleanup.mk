.PHONY: clean fullclean

clean:
	@echo "  RM       $(WORK_DIR)"
	$(Q)$(RM) -rf $(WORK_DIR)

fullclean: clean
