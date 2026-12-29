Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548554;
	b=EKo7dUfaf5BLw4sgUpReqS1tac+0h7rWFhr3dQyBuBxD++WFbb48T26o8/8u++QL1c1r
	 g6MduGw6MSPi/358ASi8dLv7FL3VxZ3R9TRp1L41+BrHJt+E7r6YKBrbrPeqZmUnFYzjd
	 NWYiaGnNFl4eyYli9CzLsk0R9MtWNKkxXxRKNhoZ8Ck98IVKSCxG8EFGiSRCGzgd5CCCN
	 3uwE9C2SeKvEiXu0/T9bJMhKk1Iro1h/YP/D37xPOaPe50MsZLzeT5oaCQk6bboL51mAY
	 0SjwSVc9SFg02/Uy0WOpumXXV2+1QmF6DVBzHUqqi9MtF2QEJmtrRihRGSx+e/kW3Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EfiI/dN/0XfkqLfYt7Yb3wNtbKeCcJuW/KaopwsBE64=;
	b=1EZZRQa1KzI8TUBjHkNB/chzMSprg0oS9cMK7yO9o2fR8RbMzFbHa4KU78C20b8EKqy2
	 /o73I78rUCCYgCiEdqKuwvkvEaCP53uTuMn+LL/DYGFPTXWqTdkJl9WjrCe82YDrac6Gk
	 LTzpdobZv2VsNEPn2gSTInrm0kiWpeVZIBJnTtUyAXXfxuF96jd/wfCk0e2f4PWy4JQpd
	 C/QVSZ0Yuvjk/0SoZUyU/UTurSwr5JVMl4IuZcP/766Pe4HTPbPAgcjZZZuR1PPXkzMNW
	 PSbkIU6YFemEap3lpNT9bctdnGCkTopy+sB4wxGvAZPhryeF5HnrJdMzLyxMQrpJLWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RtlNl5pR;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E136C606A68E
	for <dm-devel@lists.linux.dev>; Tue, 29 Dec 2026 12:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E136C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RtlNl5pR
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso1895226f8f.1
        for <dm-devel@lists.linux.dev>; Tue, 29 Dec 2026 04:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548552; x=1799153352; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfiI/dN/0XfkqLfYt7Yb3wNtbKeCcJuW/KaopwsBE64=;
        b=RtlNl5pRxyvEEu9eYO/sAYPPdm1k4y9TG7UTVNeTT8dGTHc8s8+jbobol4Hm5Es7lu
         9IDtDL5i+4owOiEhvuRzl44YFwhrXJgg9LDgMwMqneoNbi2WXrxGIk/dOMhDlgu18OP/
         JSiYAjOxGR2LOC+lA6gkVAmi1+IG/raw3qyp7j4p8XgseZqQEbVSfkzNHjG50qbrvpks
         SKoJNV0PJtyaIhiMkJiFr2VVE94rTa6XVskogWw/uP77Ucd1VE+WBYfQ7jf/eBJjxGBD
         CMCnHSzxbFqmlwKgS1HsJBx4AYm7khm4yKyM+oZGi8f0WAUoQEZmMZzAiBxOOUkFGACc
         Swng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548552; x=1799153352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfiI/dN/0XfkqLfYt7Yb3wNtbKeCcJuW/KaopwsBE64=;
        b=Nu36LrbY8Li7k/YpSfx2QKhsmCP2OGoQoHol0USLNEsMj7RsFkAlp33ADsqLlR/FfO
         MiUAlLUSJ3El2cK9ySGvrGmn/rx6wn+L2Vj3LoR4BIxuONg/aZdxiwL+8KM7/c8gE/md
         Waqbb00ExAJaf91iXkWenLDFIq9TX1M1mepJzxbPuhpAkPe3Gf0sOb34ifsla8gW9aOd
         hVydKdUCap/NqkJd/IAeqg+1i5a6uSZ8mHAbGQ7dQUtMO67+TYgO8o4rknAqLOy1Rna6
         pKBig4UD54rmfNZehHg/JA7eoTkwcKUQWku9SEjMtDxX4+Q6ypAna54fQcjMFrZIWQk0
         mV/A==
X-Forwarded-Encrypted: i=1; AL+hErEFl3ScF0nZaPOvF6P3lkIrQwaT0GPbE2QALsyP7kKWqdLCkkmcVSutJSUnfa0nbpO9Do4XSZGHkQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG7qPCobzrU+RMV6VcJ8QCrB//fKmleSwrmyUkDDmmw2VGUBsVh
	LChfkNPLHu4CCWaOHIwKNPhndwCDOWq4pd+Oi5tqJMVFtwH3EfFKTIKX
X-Gm-Gg: AZFdTZdPZyAWggZWR3rVehq+tMWW7VD08oka9CM9c5A2gNRQ8Om2cnir/ypjr3fzD6I
	VwP/T5FtzFRtl9XyZsgMcj9jv4GYmt/dGosD0k4EmdEimzBdQf5o80VwKB8SUcuo3gs+ImzyBWa
	bgOJnkuf40SZWDycvB5DJz2/e1CJ3sr1Jq4KXPpZwWEqkXNq58g7k2PriVCq2+5MXWVrFmW6gMR
	fBMSllx2BwnFUz3z2uOcZyCcjgofQHQC760WSPuo+JVk1BUm+3mvdLjqrs+hFyHTnbjNlIqFgwZ
	3dAapgBW7rSLNeM1pnbCVMeU/UNkXGmvnfUkf2fagEUw4EhwjWkOQL2WJu0oUh5UD3l1GmAhV+3
	2z8JKzL68zQC5/sfWt1pkKe8yyeSBhuABOk0EhTFY7P2klxtoM/dFMfPkJBloDpwCyqGfr8mCZX
	yT+gsZwjngOMyZS4dTht80za1l0NcKX/JB8yzmOlUaMeV8KCouY5Ua12DycQGJVIe0Q3HPvnfcT
	LusZ5bxOPZ0giEkT9VqwWGOlThpNh97FWjK7YSTD2JrJ37hBg6Ngz1/ul48VE7kpwRip6W6odKa
	JrdPLPzV1gvZexa313DyPgH6r7JD491RwVdBV/8O0ZwsnAPNy9wvyHSC
X-Received: by 2002:a05:6000:2287:b0:4f1:5b83:6e21 with SMTP id ffacd0b85a97d-4f15b836ff8mr16226791f8f.2.1798548552147;
        Tue, 29 Dec 2026 04:49:12 -0800 (PST)
Received: from localhost ([2a01:4b00:d036:ae00:21cd:def0:a01d:d2aa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm64082912f8f.23.2026.12.29.04.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:49:11 -0800 (PST)
From: luca.boccassi@gmail.com
To: linux-kernel@vger.kernel.org
Cc: keyrings@vger.kernel.org,
	brauner@kernel.org,
	dm-devel@lists.linux.dev,
	Luca Boccassi <luca.boccassi@gmail.com>
Subject: [PATCH v2 2/2] selftests: update dm-verity keyring to account for mod unload
Date: Tue, 29 Dec 2026 12:47:58 +0000
Message-ID: <20261229124831.1309521-2-luca.boccassi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229124831.1309521-1-luca.boccassi@gmail.com>
References: <20261229124831.1309521-1-luca.boccassi@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Luca Boccassi <luca.boccassi@gmail.com>

Signed-off-by: Luca Boccassi <luca.boccassi@gmail.com>
---
 .../dm-verity/test-dm-verity-keyring.sh       | 130 ++++++++++--------
 1 file changed, 75 insertions(+), 55 deletions(-)

diff --git a/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh b/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh
index 792449d356cf5..f7fe996d9193a 100755
--- a/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh
+++ b/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh
@@ -3,15 +3,15 @@
 #
 # Test script for dm-verity keyring functionality
 #
-# This script has two modes depending on kernel configuration:
+# Run each mode on a fresh boot. A sealed ring survives module reloads.
 #
-# 1. keyring_unsealed=1 AND require_signatures=1:
+# 1. Default: keyring_unsealed=1 AND require_signatures=1:
 #    - Upload a test key to the .dm-verity keyring
 #    - Seal the keyring
 #    - Create a dm-verity device with a signed root hash
 #    - Verify signature verification works
 #
-# 2. keyring_unsealed=0 (default) OR require_signatures=0:
+# 2. Pass "sealed" to test the default sealed, empty keyring:
 #    - Verify the keyring is already sealed (if unsealed=0)
 #    - Verify keys cannot be added to a sealed keyring
 #    - Verify the keyring is inactive (not used for verification)
@@ -29,6 +29,7 @@ DATA_DEV=""
 HASH_DEV=""
 DM_NAME="verity-test-$$"
 CLEANUP_DONE=0
+DM_VERITY_LOADED=0
 
 # Module parameters (detected at runtime)
 KEYRING_UNSEALED=""
@@ -89,6 +90,8 @@ cleanup() {
     if [ -n "$WORK_DIR" ] && [ -d "$WORK_DIR" ]; then
         rm -rf "$WORK_DIR"
     fi
+
+    unload_dm_verity_module
 }
 
 trap cleanup EXIT
@@ -102,9 +105,11 @@ find_dm_verity_keyring() {
     # The .dm-verity keyring is not linked to user-accessible keyrings,
     # so we need to find it via /proc/keys
     local serial_hex
-    serial_hex=$(awk '/\.dm-verity/ {print $1}' /proc/keys 2>/dev/null)
+    serial_hex=$(awk '
+        $8 == "keyring" && $9 == ".dm-verity:" && $2 !~ /[RDi]/ { print $1 }
+    ' /proc/keys)
 
-    if [ -z "$serial_hex" ]; then
+    if [[ ! $serial_hex =~ ^[[:xdigit:]]+$ ]]; then
         return 1
     fi
 
@@ -132,7 +137,7 @@ check_requirements() {
     fi
 
     # Check for required tools
-    for cmd in openssl veritysetup keyctl losetup dmsetup dd awk; do
+    for cmd in openssl veritysetup keyctl losetup dmsetup rmmod dd awk; do
         if ! command -v "$cmd" &>/dev/null; then
             die "Required command not found: $cmd"
         fi
@@ -148,23 +153,30 @@ check_requirements() {
     log_info "Using OpenSSL for PKCS#7 signatures"
 }
 
+unload_dm_verity_module() {
+    if [ "$DM_VERITY_LOADED" -eq 0 ]; then
+        return 0
+    fi
+
+    log_info "Unloading dm-verity module..."
+    rmmod dm_verity || die "Failed to unload dm-verity module (may be in use)"
+    DM_VERITY_LOADED=0
+    if keyctl rdescribe -10 &>/dev/null; then
+        die "KEY_SPEC_DM_VERITY_KEYRING still resolves after unload"
+    fi
+}
+
 load_dm_verity_module() {
     local keyring_unsealed="${1:-0}"
     local require_signatures="${2:-0}"
 
+    unload_dm_verity_module
+
     log_info "Loading dm-verity module with keyring_unsealed=$keyring_unsealed require_signatures=$require_signatures"
-
-    # Unload if already loaded
-    if lsmod | grep -q '^dm_verity'; then
-        log_info "Unloading existing dm-verity module..."
-        modprobe -r dm-verity 2>/dev/null || \
-            die "Failed to unload dm-verity module (may be in use)"
-        sleep 1
-    fi
-
-    # Load with specified parameters
-    modprobe dm-verity keyring_unsealed="$keyring_unsealed" require_signatures="$require_signatures" || \
+    modprobe --first-time dm-verity keyring_unsealed="$keyring_unsealed" \
+        require_signatures="$require_signatures" || \
         die "Failed to load dm-verity module"
+    DM_VERITY_LOADED=1
 
     # Wait for keyring to be created (poll with timeout)
     local keyring_id=""
@@ -180,6 +192,7 @@ load_dm_verity_module() {
     fi
 
     log_info "Found .dm-verity keyring: $keyring_id"
+    keyctl rdescribe -10 >/dev/null || die "KEY_SPEC_DM_VERITY_KEYRING not registered"
     echo "$keyring_id" > "$WORK_DIR/keyring_id"
 
     # Read and display module parameters
@@ -191,24 +204,6 @@ load_dm_verity_module() {
     log_info "  require_signatures=$REQUIRE_SIGNATURES"
 }
 
-unload_dm_verity_module() {
-    log_info "Unloading dm-verity module..."
-
-    # Clean up any dm-verity devices first
-    local dm_dev
-    while read -r dm_dev _; do
-        [ -n "$dm_dev" ] || continue
-        log_info "Removing dm-verity device: $dm_dev"
-        dmsetup remove "$dm_dev" 2>/dev/null || true
-    done < <(dmsetup ls --target verity 2>/dev/null)
-
-    if lsmod | grep -q '^dm_verity'; then
-        modprobe -r dm-verity 2>/dev/null || \
-            log_warn "Failed to unload dm-verity module"
-        sleep 1
-    fi
-}
-
 generate_keys() {
     log_info "Generating signing key pair..."
 
@@ -781,17 +776,9 @@ test_keyring_inactive_when_empty() {
     return 0
 }
 
-main() {
+test_provisioning() {
     local rc=0
-
-    log_info "=== dm-verity keyring test ==="
-    log_info ""
-
-    # Create work directory
-    WORK_DIR=$(mktemp -d -t dm-verity-test.XXXXXX)
-    log_info "Work directory: $WORK_DIR"
-
-    check_requirements
+    local old_id
 
     #
     # Test 1: UNSEALED keyring mode (keyring_unsealed=1)
@@ -803,6 +790,10 @@ main() {
     log_info ""
 
     load_dm_verity_module 1 1  # keyring_unsealed=1, require_signatures=1
+    old_id=$(cat "$WORK_DIR/keyring_id")
+    load_dm_verity_module 1 1
+    [ "$(cat "$WORK_DIR/keyring_id")" != "$old_id" ] || die "Unsealed keyring retained"
+    log_pass "Unsealed keyring discarded on unload"
     show_keyring_status
 
     log_info ""
@@ -822,16 +813,11 @@ main() {
         rc=1
     fi
 
-    # Clean up devices before reloading module
-    deactivate_verity_device
-    if [ -n "$DATA_DEV" ] && [[ "$DATA_DEV" == /dev/loop* ]]; then
-        losetup -d "$DATA_DEV" 2>/dev/null || true
-        DATA_DEV=""
-    fi
-    if [ -n "$HASH_DEV" ] && [[ "$HASH_DEV" == /dev/loop* ]]; then
-        losetup -d "$HASH_DEV" 2>/dev/null || true
-        HASH_DEV=""
-    fi
+    return $rc
+}
+
+test_sealed_empty() {
+    local rc=0 keys
 
     #
     # Test 2: SEALED keyring mode (keyring_unsealed=0, default)
@@ -843,6 +829,8 @@ main() {
     log_info ""
 
     load_dm_verity_module 0 0  # keyring_unsealed=0, require_signatures=0
+    keys=$(keyctl rlist -10) || die "Failed to read .dm-verity keyring"
+    [ -z "$keys" ] || die "New .dm-verity keyring is not empty"
     show_keyring_status
 
     log_info ""
@@ -855,6 +843,38 @@ main() {
         rc=1
     fi
 
+    return $rc
+}
+
+main() {
+    local rc=0 old_id keys reloaded
+
+    log_info "=== dm-verity keyring test ==="
+    WORK_DIR=$(mktemp -d -t dm-verity-test.XXXXXX)
+    log_info "Work directory: $WORK_DIR"
+    check_requirements
+
+    if [ -d /sys/module/dm_verity ] || find_dm_verity_keyring >/dev/null; then
+        log_skip "Existing dm-verity module or keyring; need a fresh boot"
+        return 4
+    fi
+
+    case "${1:-}" in
+        "") test_provisioning || rc=1 ;;
+        sealed) test_sealed_empty || rc=1 ;;
+        *) die "Usage: $0 [sealed]" ;;
+    esac
+
+    deactivate_verity_device
+    old_id=$(cat "$WORK_DIR/keyring_id")
+    keys=$(keyctl rlist -10) || die "Failed to read sealed keyring"
+    load_dm_verity_module 1 1
+    [ "$(cat "$WORK_DIR/keyring_id")" = "$old_id" ] || die "Sealed keyring replaced"
+    reloaded=$(keyctl rlist -10) || die "Failed to read reloaded keyring"
+    [ "$reloaded" = "$keys" ] || die "Sealed keyring contents changed"
+    log_pass "Sealed keyring and its contents survived module reload"
+    test_sealed_keyring_rejects_keys || rc=1
+
     #
     # Summary
     #
-- 
2.98.0

