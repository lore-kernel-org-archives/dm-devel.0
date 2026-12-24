Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101270;
	b=Erl055BEhSxoJm/1oU7dB2A1T5gxV77Yx48zArw7VoMAaM03bHN0XGHKO3DdedUxwfET
	 jzez6uHJNVhOqaLx7jE5y3GyPwepEZi7OFeRiqyvXSxqlaaqJI5uWk88aCSslusZInirn
	 hdysUjHkEPuBh488kByBtnWbVvRkBdgTfDIg7kxzBuqzv+pMoBVuR3CjAk44wEraf4sH0
	 r6FXmnXdieRJy5hNcDbRx2RhQPpP/ulPiz1UU93kN6aoicc0k1t1X+tcDZFMbGbEeA5UN
	 FNloSTth1HBxmVfbtpGdMae2nk6FDsBWQUSBqJEVtV4MICBoeHrpiCPsk0ePOjKViEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=k5cQKdZvfGQ+Rd8T/xC7yop1HQY2CYa0ZJVRKEzAYdk=;
	b=AyAKzy+Q4Jx6mqhgz4wIuBoA71nLBSefnG0WON1+UiVA8weRAfm5p+MGtSF35+MXHs40
	 wQ3f/agapZ08rQIuGT0fjD0A+TDsOvfO5pdaviqduMbThqeipzogIitgpzKGXJcGNSAEu
	 0p23cNJzsQgAMYGwLb3xF08uJTm0ZjMWubDzmJICX3qg/p7U2V69Gkj8nWJDKxkD5ekXn
	 vJC9UGA1LjUKwYLX6K7bacpAt1NBM0GvpuyT5pDazVdFLVCABYjKDHo85h2eqHoQfT73j
	 MJSkFxh1uEIXxdExtG6tKUiSSard3Bq8B2vS+Vi44eNtIFcVI8k7oU9p3/LdsKM4WTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAl1b0Nk;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFEF606A31A
	for <dm-devel@lists.linux.dev>; Thu, 24 Dec 2026 08:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCFEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAl1b0Nk
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f59c999af7so20498535ad.2
        for <dm-devel@lists.linux.dev>; Thu, 24 Dec 2026 00:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101269; x=1798706069; darn=lists.linux.dev;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k5cQKdZvfGQ+Rd8T/xC7yop1HQY2CYa0ZJVRKEzAYdk=;
        b=aAl1b0Nk35bGtFSqx6haOLkl9GLhG6RhKKj7+CioNlJDqW79mQnwag2IOWXp7TAmaD
         jF52WpJXqFFxhpAcj0mW/09G+XMEOM32bjDPCSRiT/PwiJ+/i3vhby7I48VhEOU1tQsA
         Jyv5EjPxTa+9kZ4lv+BEGbfP6wNw/of2+iYi5AMJSNKAJJyB4RaYK2XxKWDWXIOkNDH9
         vpd75+vz41eEPLHxgXzRwispiyzh+rpZkU4oPzP4SN2byGUu+9DyhDF4J8Jq7KISxJFX
         cxHLebId/pS96qSHCY/HVxKnNwIa0Or6UiWbG5AypvkhPrS9pc+qGojM2PCRRou+rYM/
         BSDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101269; x=1798706069;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k5cQKdZvfGQ+Rd8T/xC7yop1HQY2CYa0ZJVRKEzAYdk=;
        b=qJvoCEmjEy3H9dNjBoGNVdd5Da7TLtofVlAzuTjOh4w9FpOUV5EfoW97M1C83Tln7/
         8nq1FQJgXDuiSd/Hw9VCTFAswWMrqQq5T6QaMNghXxQ/AEbTZBlje9EYquBI0YZG67fi
         qnGzSbUXnkq1idMlU3eTi9AyNC6OkUm+y6q/D9Hfz7PU/x5GBnWgUysF/s41qNzq6phz
         9BdA1MwZ8L4CXkCy0jobMoFTm+KLkWShfRMzyPj9iKxNk/zPWQn6ATqOekLEIwcPPufX
         FW+4l+QAXUoXO4qw8+McJb0nn+JX2RVLu4xez1Hkaxs2Rkoc1K5V54rPL7zF2axggcNp
         4R1g==
X-Gm-Message-State: AB4q+uH1EcJo8jkq56EpA3NB92h0l5dIsmnzGmw/m4mwWxAYefVAZ/SC
	a3McimoxtjxoWrRo7txqq1/O+HgNRK1NYLsVTx5gWvN8Rc4rSpYI69IW
X-Gm-Gg: AZFdTZfnGMY3FwhUD/dWmNUPi5tZVZUJaQc53XciSvvHd0qWRPCtYa8P8d6bWeh3cY2
	O1xwigpV2PajIEiOQnPcPHXErm5e6rgJAucOVKpU8UpRAHVDqwsR4pnbQ4worxeoMrl50ZvhEHq
	mGkQ/GZp8ZmjzDYuhg0qhk0HJbK2YNvnBxJguB9cmKVFLV6cnu09q3vU9cpHIB+FdVe+6JpC47I
	ZQ4CZiPpBGFDZ6zzkX/Zu6f5jHW9HWqcY7S8zvlSVUzpeL/aTuDIF8Pz0xEp8/8VPhOFKM0M8bG
	a3xychRHtA71V7jCZRa2bHGkXhka2Cwtbh0wP3RGyZu/hKrPnL1D6B0XG1mNA1Sn7QolX9kGN1U
	FHpn9CYDE9yVII727cOv2uQuxp//7pfyb3xB5Lk92RUDb2I00Q7u5QUAepOrb469pOEPOAREmfd
	GPcPkCUmkY92dDYnUbiKZFtVsT1/zzbvTHCg5Xr7PkN4/lDZiFsLqKlfCTEtzVPKLmoz2zQzM8U
	Sw/PDxnfNn5+i0l9OtynyfJphfOR6spJfv5y2pWnTDvT4lfZgcpWq7K+0redbeLwtcGWxtQiOj3
	6GMlk5KmzJMcBdPAlgaZMVPHD3ip1/W+PKU6WKMsCvTNpT+xUHyL+TuICcqLMKk6AoYTiBXCM7z
	WfdLzAhA=
X-Received: by 2002:a17:90a:b82:b0:3bb:e710:32f7 with SMTP id 98e67ed59e1d1-3bbe710345emr2876810a91.38.1798101269104;
        Thu, 24 Dec 2026 00:34:29 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm22709479a91.8.2026.12.24.00.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:34:28 -0800 (PST)
Subject: [PATCH] dm log-writes: Drop the super block reference when logging a
 block fails
From: Alex Guo <alexguo1023@gmail.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
 Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:34:24 +0000
Message-ID: <179810126444.3850431.5016793608664247191@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list

log_writes_kthread() takes one io_blocks reference for a pending block
and a second one for the super block write when the block has
LOG_FUA_FLAG or LOG_MARK_FLAG. The super reference is consumed by
log_super(). If log_one_block() fails, log_super() is skipped and nobody
drops that second reference. Every other io_blocks increment in the file
is paired with put_io_block() on its failure path.

log_one_block() can fail when alloc_page() fails in write_metadata() or
write_inline_data(), for example under memory pressure. io_blocks then
stays above zero, and log_writes_dtr() waits for it in wait_event()
forever, so removing or reloading the device hangs.

Drop the super reference when log_one_block() fails for a block that was
going to log the super block.

Fixes: 0e9cebe72459 ("dm: add log writes target")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
      FUA write or "dmsetup message <dev> 0 mark <name>" queues a block with
      LOG_FUA_FLAG/LOG_MARK_FLAG -> log_writes_kthread (drivers/md/dm-log-writes.c:470-486)
      increments io_blocks twice -> log_one_block() fails (alloc_page failure in
      write_metadata :228-232 or write_inline_data :281-284) -> log_super() is skipped.
      Later log_writes_dtr() waits for io_blocks == 0 (:626-627) and never wakes.
    
    Similar fixes:
      Same file: write_metadata() :252, write_inline_data() :312 and the error label
      of log_one_block() :397 all call put_io_block() on failure; the super
      reference is the only one without a failure-path release.
 
    Build: Compile-tested with x86_64 allmodconfig: drivers/md/dm-log-writes.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/md/dm-log-writes.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/md/dm-log-writes.c b/drivers/md/dm-log-writes.c
index c72e07c3f5a0..ddfa0b6d46ba 100644
--- a/drivers/md/dm-log-writes.c
+++ b/drivers/md/dm-log-writes.c
@@ -479,6 +479,8 @@ static int log_writes_kthread(void *arg)
 				ret = log_one_block(lc, block, sector);
 				if (!ret && super)
 					ret = log_super(lc);
+				else if (ret && super)
+					put_io_block(lc);
 				if (ret) {
 					spin_lock_irq(&lc->blocks_lock);
 					lc->logging_enabled = false;
-- 
2.43.0

