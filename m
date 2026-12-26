Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253502;
	b=mk9hASYKCmNm2zxwEd24PA0apOs+KD6RHwngZIAJOqX4Rai9ISDPsC5/MgKEZltikntf
	 z2E3rz2kAfm+dk5Ejk/ZO2YX4V+tvFQseKEBsqJpBGO1qMrOOG1CeVg2l1sexQL0XH1dd
	 rT++ypSu9zUB4iC6Ig7ySyNKfXHVxSyfU71z2chJCxH5L1gbvR+v46iX3JRC1qvYdqcM2
	 kPN/4lvnLbhr8GUGouJRg/9+rAorqOawUDbZv86g8xCPSMTSrCCpEfMdgEUfkcQo97wbs
	 wnKSIxBFAxdx1NtOv/DvCPGkPwB3Fd5MPAhwQglKn4p/cLSF8ZF86WCkw15DK7+RlqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uxNolggZ1zZOu/l8dJk6EcY+bIvc6LlDoVmU8HqgAzY=;
	b=KAQ9yWfL7cjljw1cGEqippP42YwUgNBRvhoLFsiADe+ztE3X1p5SyLM8d/73Uma2bjpH
	 1TviLhNOv0+QtXNeI0zt9AIjcb4NxM9efZ5CZssRT73E+sgpbbbypn9SpWJ67j6IJ76IW
	 fmOi/maenUjzqJYHHbHM4bfB8IUnDM+3CSDvtxi+Wd6fNU3BzjzhHDyyCB7QvZLWA3fvV
	 gRzh9vFKWXpJZhAwlklI6h7iqN+rU1BPrml1Qgqj/CeF0OaaPojQnOjh+Vqa6zNmPCKvb
	 +XttFdIkvcaNlqyF6HjOxp+l+AJq0cGcwQFu/2zWEHD2BIoNgh+kfKWcBuZp96uo4qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n4KWQ9t/";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8456E606A31F
	for <dm-devel@lists.linux.dev>; Sat, 26 Dec 2026 02:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8456E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4KWQ9t/
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab327ff1bso2495546eec.0
        for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 18:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253502; x=1798858302; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uxNolggZ1zZOu/l8dJk6EcY+bIvc6LlDoVmU8HqgAzY=;
        b=n4KWQ9t//tA95+T8HK6gnoeDHT0eZFCMUTz6i2yOiP9v47abBbiXBaPEAtHGDu6B4C
         Q88pS7BqbSYn31SiIUXxyfjHeabz5ZKeqRKyxnCYlOaov0Klos/BGrTcDnDUNm08iWAS
         Cjrj1xXiGDvaCTBwG93i+mcDEYwA+yZJXpP21h67gCKqk/k+jPx8AV9VIBCgJF+tRi3X
         SlBQNr29slfxj8di4EUd3HEU/TgCGk5yrMpKJoB7pE6rb+rDtkljeU/cNdCHCkeS5hpz
         emIYqoy1u5g2+5Z/w3xX9L1h4OoNaBJ/VPZhHRA5Px23bbq9PVmR/JJjqIbkNDslkshi
         MUxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253502; x=1798858302;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uxNolggZ1zZOu/l8dJk6EcY+bIvc6LlDoVmU8HqgAzY=;
        b=N4f6Q9PgPO6zkYH9G9RpzQudn6rC0XITYgNaSAMZLLN6kf8Un9UKr6VIrxh/GXqVlE
         EhOjgUXnXHnTJ0LueeS2cIapGCIXmwEOu1SXzmVDUCFCz2Ci0UBWONuCicQMGkXZpcIF
         Y8mBmc2juVWdgPPuaPl86X/blzHR/fnxat1B9HTLuxjP17HZ1hdI9aE5Fj8fbcNK+CWR
         PzzCqOhkNXMMqvQBTPnypm9PYu4xanE77ncCo1vuVHIwUZjUpqSevir+PftB/AqqvfzW
         pqLiSyFjtj5hshfqK70/slL6MQQbiH5bcciAUhZWmrLpxeloRtavYBIO6/j78owS4Cpo
         P7Sw==
X-Gm-Message-State: AB4q+uGBmqYGgy+Lnqibv9LIVesvMjF+MsGLiYZzLerip4MoROYQdz3j
	XixGnmSre2uwBItoExaFjoVWdX0pVocQBNEQX18POwG11yVYqUJQtgSC
X-Gm-Gg: AZFdTZctuA+xF+DXyN4tf7CwGCvlg1nxCI2Sdf++Qx5cBHK3HBayLt9/Ch2gi9Vjt+5
	qiwkVjuyuaIbP8xKW0X/eqQ7wiA5OJbzQCErvH8LOJ1t0+NVyvXbHL6Egzl48OngENTNt9twUsv
	DbrZpV68XnUDd9RLAeyUzw9cXiuX3CRDKZVGOjgvmKZOhdDocE3tS7hzItxgS86JrdXgmrhKA3i
	3rfvAKTokL9C0DlgNRp0ri4fmT7R/JZcaOuhVHM1Hzx7qe391tWVOW6/u5uWBeH1kkAvsh2dI1V
	hqYBsDJpdtJMQS1QuXL/8e2GLAPIyC2EP1cH6+IkLuYD3cclexseWjwH+0bNA1tCj3UTA4oU6Dc
	NeWb05cLBZfMnkOSEqmMcCy1nDlT81J6CzKb0G8sjkZeagHkO4WZFwlcKTyehHUfSaRGRXKOBVB
	JIjTyfPIqdGJ9N7MD9ik4Wag9IzFNxxE2YNs7R31OQoJq/21s7n90ESEp+VsAl8eYHRr6ZJds4C
	cx831ODqmOduSKFS5QhnmSjUTWdC9yG+07156j/ZHq8YududRGQN5a5SOOqgnZRxCciM2zduXmn
	uKhGUqikNuwLzJn6CsFlFAOGXXYklsmkr6pj5cSTV28ksNL4/Z4YY/sgNJ2kcTDBpNJTx+wMyMN
	j
X-Received: by 2002:a05:7301:dd94:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38ad4b28864mr15318674eec.16.1798253501373;
        Fri, 25 Dec 2026 18:51:41 -0800 (PST)
Received: from [192.168.1.10] ([138.2.227.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm42920284eec.15.2026.12.25.18.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:51:41 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, syzbot+3de65d76e09d6917dd63@syzkaller.appspotmail.com
Subject: [PATCH] dm-clone: zero-initialize region_map bitmap in
 dm_clone_metadata_open()
Date: Sat, 26 Dec 2026 10:51:21 +0800
Message-ID: <179825348110.35552.18442404284937488341@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dm_clone_metadata_open() allocates cmd->region_map with kvmalloc()
instead of kvzalloc(), unlike __dirty_map_init() which uses kvzalloc()
for its bitmaps.  __load_bitset_in_core() only initializes bits
0 .. cmd->nr_regions - 1 via __assign_bit(), leaving any unused high
bits in the final unsigned long word uninitialized whenever
cmd->nr_regions is not a multiple of BITS_PER_LONG.

Immediately afterwards, bitmap_full(cmd->region_map, cmd->nr_regions)
calls _find_first_zero_bit(), which loads and branches on the full
inverted word (~addr[idx]), triggering a KMSAN uninit-value report.

Allocate cmd->region_map with kvzalloc() so the trailing bits of the
last bitmap word are zeroed.

Fixes: 7431b7835f55 ("dm: add clone target")
Reported-by: syzbot+3de65d76e09d6917dd63@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2c84c2.2b5b5d80.356c7.0a21.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the KMSAN uninit-value report in QEMU x86_64 with the
syzbot C reproducer, writing the fix and changelog, and verifying the
patch before and after the change.

 drivers/md/dm-clone-metadata.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/dm-clone-metadata.c b/drivers/md/dm-clone-metadata.c
index 75ea39d18..011b9c4cc 100644
--- a/drivers/md/dm-clone-metadata.c
+++ b/drivers/md/dm-clone-metadata.c
@@ -568,7 +568,7 @@ struct dm_clone_metadata *dm_clone_metadata_open(struct block_device *bdev,
 	cmd->fail_io = false;
 	cmd->hydration_done = false;
 
-	cmd->region_map = kvmalloc(bitmap_size(cmd->nr_regions), GFP_KERNEL);
+	cmd->region_map = kvzalloc(bitmap_size(cmd->nr_regions), GFP_KERNEL);
 	if (!cmd->region_map) {
 		DMERR("Failed to allocate memory for region bitmap");
 		r = -ENOMEM;

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

