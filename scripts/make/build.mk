.PHONY: vboot

$(BIN): $(OBJS) $(VBOOT_LIB)
	@echo "  LD       $@"
	$(Q)$(CC) $(LDFLAGS) -o $@ $(OBJS) $(VBOOT_LIB)
	@echo "done: $@"
	$(Q)$(LDD) $@ || true
	$(Q)$(FILE) $@ || true

$(WORK_DIR)/%.o: $(PROJECT_DIR)/src/%.c | $(WORK_DIR)
	@echo "  CC       $@"
	$(Q)$(CC) $(CPPFLAGS) $(CFLAGS) -c -o $@ $<

$(WORK_DIR)/valstr.o: $(PROJECT_DIR)/src/flashmap/valstr.c | $(WORK_DIR)
	@echo "  CC       $@"
	$(Q)$(CC) $(CPPFLAGS) $(CFLAGS) -c -o $@ $<

$(WORK_DIR)/elog.o: $(PROJECT_DIR)/src/commonlib/bsd/elog.c | $(WORK_DIR)
	@echo "  CC       $@"
	$(Q)$(CC) $(CPPFLAGS) $(CFLAGS) -c -o $@ $<

$(VBOOT_LIB): | $(WORK_DIR)
	@echo "  MAKE     vboot library"
	$(Q)unset CFLAGS LDFLAGS; \
	$(MAKE) -C $(VBOOT_DIR) \
	  BUILD=$(WORK_DIR)/vboot_lib \
	  CC=$(CC) \
	  PKG_CONFIG=true \
	  USE_FLASHROM=0 \
	  DEBUG= \
	  hostlib

$(WORK_DIR):
	$(Q)$(MKDIR) -p $@
