Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224390;
	b=ZHmcv4Lt9Y/95hwq+NSZNtxuCi6HKV7jRt1vqAK2lSOHU2xIFOB2a4uo22+fV+lqaEdx
	 BBvBpoiOONQhjFEVkx6koAdumzCpuTQ/kv7HJQvE9r0wyllorACU/4hLb5haIzyJnDVAk
	 P4AzRgNZhOaLFS2BFf9GmYT3iTzUO9nLx3v34M/Hgr0rmdhWYci9otPAdJefHyL8olkm6
	 cnPAbrRrwHtt10GuXEsmCGTLnNkqriq5XInKLsR84RqDoNTNjHUpsOceWeQc7GAUsnVos
	 wzct7kI2fDafRqLBQYEpxiIP69Eh5Dd5PwhskhhYctrakfHqZ7ihCUo/5r4E6PxKCRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YyYI9pMTk9trsfbqzNWcwp5uxoIx8W3gj4oA0jqaDhU=;
	b=yvgawxAirNQrzWHDTm32XI58VSs5CuG73mG9IhEzuX92u1Xml0kKMIqxY9IO51lQ0hVU
	 WiFA9hntpj6BRKMyFfoCIRbS+bcPYtI1WyW0y5Z5zmx6L+FQR3eu7CUzSPvC5Ts22uIgF
	 WU21VZpg516wBtQUqYW3P4Wn90SjXkg4GpCnePzbiFXeAa1IpARQHwoHcTXy3MSQyh9FA
	 mMRRGS+4iO4WB/bAxz5yXpVv+Kd1pnCQccnQXXkcDx5P4rSdNHVQweMrz+mgAEwKSAKcx
	 v4Pr13zg4C4GZeCBcs7yRcy4JAdQG1t4CZdmNPsUh8LvUXgvb2HqMIU2UlF1sI2N/oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="GBLFoIw/";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C4D606A31A
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 18:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=GBLFoIw/
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f151f8c807so1178552f8f.3
        for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 10:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798224389; x=1798829189; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YyYI9pMTk9trsfbqzNWcwp5uxoIx8W3gj4oA0jqaDhU=;
        b=GBLFoIw/Yb8Mg6y8QE77diAyrXRxheY3PrCmoIg14nej52ipn8/2ePSD5ejj9MUBvP
         qcbSR9IfOlCkGkhLLlNhhBH/ItEKauH3hg/Z5w+cZT7996xCvi5N+eqIDNqDrcODFqpO
         wdgG+rQdlM+ohcY+YuVkriSUmgoEBFct1MOY4+NCE6KF81sbfSTS8spXlYnRhAYlqvct
         RvpRxu8HcE6iNuXWf2gqhPbAHje0rPDRBOk88Ilb1sJoKmLrOkFj/zvUQc8SJLXHbPqp
         opd2uGOktziIPe2eoI9MUvdHqvpBoiNjaB1YUqxNT665xE/KagFlXZCfFeQFS14eUmBY
         eKjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224389; x=1798829189;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YyYI9pMTk9trsfbqzNWcwp5uxoIx8W3gj4oA0jqaDhU=;
        b=Hun7wNoRSLxQ75UDJClNPdkHrJ1WeHxsuKhhiSzsg1hPZV0A1MAYzTcz3sL5IGI0qi
         MPp04D8ttaeTfoNBDoP+zOBesTXqkQE2HSKDWJHNkvSzBGROZ9wgFZaTaqsYjP+i8nHn
         PT31DWOUMHkhvc+oJUM80J3fWvPxqOqdp9dkpmwIRS1zUIuuEyVGachp0mUzvHfM9LUM
         lIoMie7N0Ml1KXiIFej1qZgBD3PuuKmRxwfPqQ3zqZIy3r15aNGxvrF72NR6BIWQuQuv
         s/pdpILa4ChIqVh30cf1k06UP/o5MLe/s7KpCjHBRYVuol1NtPWW+ras/HiSaGSydma5
         4nBw==
X-Gm-Message-State: AB4q+uGtl5mQVWJ8BWHzQUuKWeKWCcKO9sjbKOLxjg1RDOVXsQSzKzk1
	VXZMP8BFgkEirooOrNWruW6oB6ALf2kv+1rkb+FHBOMe6sY9yD3TGqduDInJhfVnmYk=
X-Gm-Gg: AZFdTZf4eNgWDvTkbsUIChXWBgfn2t3Devy9kK0aUjPnsO1luUSYrLE44K/CV58b2IA
	ASxhuzEgHxf1iu3fZ9rHeXlIbanPfqFXgNDFo+OMDdkHg+bbfUJuJoTjScF/gtBQBaVloUtWRTm
	dnNtoglKNBO0W6jIi1gPkTehCAlQ7GxP3RGWPYqZP304nGA6DKsR5DzJG7rCbTkbBW87LgebOQ6
	YnNl8SPiPJIYUP+KfVZkWrDBlq/YlbEIpYmPpIscgYm2v9eyiYZ/n86ICdJJLiOS50lWwMNyV4H
	SfP6RibUi17GVpwcqk1U2rzX6n+2Urkz/2xy2MMGV7npollJpBEslbV61NGZ01d1Xrvyc8xwDME
	v4nQghIOb56bAvg0vfQzwWfE31lgrQMgfH8OLQfktiFv6+IK7cj5efiYxBHIEzU2IysnOrJUCOQ
	0e9V+MQHtNxnXgQaI1HA7bqTls/E/9lIZQDgCJdQc1T1pIM9B6lcRokvSVXOBPEXpQHfXI2wfN6
	nWB2pshvtXDRWZx9g34ETEPbFxXpOBoqwZ/K4iKWAgYDVLcMzlXnpHZRyWva8OiERYFAmrG1dDQ
	Zrlde98nxtbOEwmiccASR1IqreV2jGxy9JiQIr5zZKYfPqNKHJKfUFzt0Fk1/9SfRJTzJGcqavD
	9/b1Da1l81xYqkVSUk59mvA==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bdd4b23460mr191366135e9.23.1798224388765;
        Fri, 25 Dec 2026 10:46:28 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm45426674f8f.56.2026.12.25.10.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:46:28 -0800 (PST)
Date: Fri, 25 Dec 2026 19:46:27 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: linux-block@vger.kernel.org,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: dm-devel@lists.linux.dev
Subject: [RFC PATCH blktests 3/4] dm/005: test SEEK_DATA and SEEK_HOLE on
 dm-thin devices
Message-ID: <05cc6b2dfdd67971f395c2ac2ca3ff6a276a782d.1798222590.git.lars.ellenberg@linbit.com>
Mail-Followup-To: linux-block@vger.kernel.org,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	dm-devel@lists.linux.dev
References: <cover.1798222590.git.lars.ellenberg@linbit.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798222590.git.lars.ellenberg@linbit.com>

A thin device over loop devices on tmpfs: an empty device, partial block
writes, a mapped range across several btree leaves, buffered writes,
discard, a snapshot, and an external origin whose holes show through
unmapped blocks.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 tests/dm/005     | 104 +++++++++++++++++++++++++++++++++++++++++++++++
 tests/dm/005.out |  49 ++++++++++++++++++++++
 2 files changed, 153 insertions(+)
 create mode 100755 tests/dm/005
 create mode 100644 tests/dm/005.out

diff --git a/tests/dm/005 b/tests/dm/005
new file mode 100755
index 0000000..77dd1dd
--- /dev/null
+++ b/tests/dm/005
@@ -0,0 +1,104 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Lars Ellenberg
+#
+# Test lseek(SEEK_DATA) and lseek(SEEK_HOLE) on dm-thin devices. Unmapped
+# thin blocks are holes, mapped blocks are data. The test covers partial
+# block writes, a mapped range that spans several btree leaves, buffered
+# writes, discard, a snapshot, and an external origin whose holes show
+# through unmapped blocks.
+
+. tests/dm/rc
+
+DESCRIPTION="check SEEK_DATA and SEEK_HOLE on dm-thin devices"
+QUICK=1
+
+requires() {
+	_have_program xfs_io
+	_have_driver dm-thin-pool
+	_have_driver loop
+}
+
+seek_map() {
+	xfs_io -r -c "seek -a -r 0" "$1" | sed 1d
+}
+
+seek_one() {
+	xfs_io -r -c "seek $2 $3" "$1" | sed 1d
+}
+
+test() {
+	local dir="$TMPDIR/tmpfs" meta data origin pool=/dev/mapper/blktests-pool
+	local thin=/dev/mapper/blktests-thin MiB=$((1 << 20))
+
+	echo "Running ${TEST_NAME}"
+
+	mkdir "$dir"
+	mount --types tmpfs testfs "$dir"
+	truncate -s 4M "$dir/meta"
+	truncate -s 128M "$dir/data"
+	truncate -s 8M "$dir/origin"
+	xfs_io -c "pwrite -q 0 1M" "$dir/origin"
+	meta="$(losetup -f --show "$dir/meta")"
+	data="$(losetup -f --show "$dir/data")"
+	origin="$(losetup -f --show "$dir/origin")"
+
+	# 64 KiB thin blocks
+	dmsetup create blktests-pool \
+		--table "0 262144 thin-pool $meta $data 128 0"
+	dmsetup message "$pool" 0 "create_thin 0"
+	dmsetup create blktests-thin0 --table "0 131072 thin $pool 0"
+	udevadm settle
+
+	if xfs_io -r -c "seek -d 0" "${thin}0" 2>&1 |
+			grep -Eq "Invalid argument|Operation not supported"; then
+		SKIP_REASONS+=("kernel does not support SEEK_DATA on dm-thin")
+	else
+		echo "empty thin device"
+		seek_map "${thin}0"
+
+		echo "direct writes at 1M, 3M+100K, and 32M at 16M"
+		xfs_io -d -c "pwrite -q $MiB 4k" \
+			-c "pwrite -q $((3 * MiB + 100 * 1024)) 8k" \
+			-c "pwrite -q -b 1M $((16 * MiB)) 32M" "${thin}0"
+		seek_map "${thin}0"
+		seek_one "${thin}0" -h $((16 * MiB + 12345))
+		seek_one "${thin}0" -d $((MiB + 64 * 1024 + 1))
+
+		echo "buffered write at 56M, not written back"
+		xfs_io -c "pwrite -q $((56 * MiB)) 4k" "${thin}0"
+		seek_map "${thin}0"
+		sync "${thin}0"
+
+		echo "discard of the block at 1M"
+		blkdiscard -o "$MiB" -l 64K "${thin}0"
+		seek_map "${thin}0"
+
+		echo "snapshot"
+		dmsetup suspend blktests-thin0
+		dmsetup message "$pool" 0 "create_snap 1 0"
+		dmsetup resume blktests-thin0
+		dmsetup create blktests-thin1 --table "0 131072 thin $pool 1"
+		seek_map "${thin}1"
+		udevadm settle
+		dmsetup remove blktests-thin1
+
+		echo "external origin, data at 0-1M, size 8M; writes at 4M, 12M"
+		dmsetup message "$pool" 0 "create_thin 2"
+		dmsetup create blktests-thin2 \
+			--table "0 32768 thin $pool 2 $origin"
+		seek_map "${thin}2"
+		xfs_io -d -c "pwrite -q $((4 * MiB)) 64k" \
+			-c "pwrite -q $((12 * MiB)) 64k" "${thin}2"
+		seek_map "${thin}2"
+		udevadm settle
+		dmsetup remove blktests-thin2
+	fi
+
+	udevadm settle
+	dmsetup remove blktests-thin0
+	dmsetup remove blktests-pool
+	losetup -d "$meta" "$data" "$origin"
+	umount --lazy "$dir"
+	echo "Test complete"
+}
diff --git a/tests/dm/005.out b/tests/dm/005.out
new file mode 100644
index 0000000..287912b
--- /dev/null
+++ b/tests/dm/005.out
@@ -0,0 +1,49 @@
+Running dm/005
+empty thin device
+HOLE	0
+direct writes at 1M, 3M+100K, and 32M at 16M
+HOLE	0
+DATA	1048576
+HOLE	1114112
+DATA	3211264
+HOLE	3276800
+DATA	16777216
+HOLE	50331648
+HOLE	50331648
+DATA	3211264
+buffered write at 56M, not written back
+HOLE	0
+DATA	1048576
+HOLE	1114112
+DATA	3211264
+HOLE	3276800
+DATA	16777216
+HOLE	50331648
+DATA	58720256
+HOLE	58785792
+discard of the block at 1M
+HOLE	0
+DATA	3211264
+HOLE	3276800
+DATA	16777216
+HOLE	50331648
+DATA	58720256
+HOLE	58785792
+snapshot
+HOLE	0
+DATA	3211264
+HOLE	3276800
+DATA	16777216
+HOLE	50331648
+DATA	58720256
+HOLE	58785792
+external origin, data at 0-1M, size 8M; writes at 4M, 12M
+DATA	0
+HOLE	1048576
+DATA	0
+HOLE	1048576
+DATA	4194304
+HOLE	4259840
+DATA	12582912
+HOLE	12648448
+Test complete
-- 
2.53.0

