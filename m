Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580384;
	b=LVfbLg0bsKeBj9+5Qu6jW5piog1N2Umuwuex0T2x032hc3oEwbpIqJOoIr71NEaF7jsB
	 /c7XFNSlh0fy8xw0AAFsKATirQLrXWBGJDMfERYp9TiGi7YyHmCXXwlrwPdP4sH5iZf0y
	 EJlU0qjSYj+lLYkw57es+V/Ow2XSC+Y+BIQHTWQlulIct+YgsTcTrZC5vC/l617U/RaSX
	 H31g8mse99XNsF47e2BYvkDK8cgYyjqeXkj4vkmKazJGmt9kdZaFCF8kMvfl+mBq50dVs
	 aIKyPwK/q0ya61wUutL8bhKGmdVIMZGzNwuGaHzEXP/NEvDlI2yJ3m1wk4COEsVPKVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Patchwork-Bot:Content-Transfer-Encoding;
	bh=k4JDIo/Ep7SbTPmUFj352q7/s/3MG9fbYIm/GK/M/No=;
	b=lR3FzPwlZi3EIk764YR9AbiG2t8X8f3hlr5R+is6DXGATePlPXHpUBQC4wh80Vct6Uu8
	 kFPLVy/llSrchB2Y+Dx3OkT7WYiQP+jYwFeJmT/N12c4QtoGIGab6uXjwIoAH4sAuvSrK
	 9olu9mqCWboD6B0ieug34tTk6i2LHf6qR+PY3gEXQAF3epXhA13TXlAH1P4vP7gFxb9y5
	 GBAEPORYU3dU4m3+9iVF0dEkMs4wPNNGH+jGvjDbFgt7zM4flOv2GgC6nKtCCHwduZA+U
	 Wwdo16U5O3egawGGENUDxAdkdk9h5YaagsivwsLO1u13/75CAUR3lrlGjB7RpsClaDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWePb5CC;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362A4606A321
	for <dm-devel@lists.linux.dev>; Sun,  6 Dec 2026 18:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362A4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWePb5CC
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a3dd785f65so292579f8f.0
        for <dm-devel@lists.linux.dev>; Sun, 06 Dec 2026 10:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580383; x=1797185183; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4JDIo/Ep7SbTPmUFj352q7/s/3MG9fbYIm/GK/M/No=;
        b=jWePb5CCUnPOfG/c/6IzJGvpIyLHsrajdzFg0eUxhqQTByc4H+DIcAN8vfEs2qoOJn
         onki0NhP4MksioklahqzqZNLGs3oQ5DHs3RbcxKiWg89Lu/Kyq6O4I5gYLqHslRv8NZp
         ZHH5j+qDp4nr3PGnqnFubHn1EeZ49uyU7jLDOYEd9H6TCUwu44B5pJtumCOJBciuTD2Z
         GdVn3XxHWHPijBhiIeXqvYhb/LW+1cmEE6Fq04woCFXiwedvaU2/YBAvDu21NnXvA9ec
         XFdOLw7jstJq9E4I/7WwP1QH7tD7Xv51amJEiOVYKTp0WO4F7Devvzfm8n5AZDSwnMCG
         UODQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580383; x=1797185183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4JDIo/Ep7SbTPmUFj352q7/s/3MG9fbYIm/GK/M/No=;
        b=JItQz9OraLQozJ9Sp6MxiCAzOUPeT/x9kK7pmC/ik7jUFsnzRapYOKrkAlkd3oiK81
         1NH9XdrhxzxlQBP7vV4wQyAyzocKdYINRr3dmHMo5wWLu+W7WAIhFaQ8cj3R5pkK0W58
         KU0ezvxCkTnb4nhSK0dJf2GQ7eMhYNLmndLkTlgjuXLwtyUUv/V2hVUt1om63BV0jwj2
         o1UCzLIQ5Fk4V82n56HXCnhmuWz8LKskg2rm4/qBQ8Upziju4L/Lh+FD1KdBE9tNTM36
         RBHL5nCI6SJY/l9+eYAKCmXIf7bESmj9j8t/5O44Scys30FtMYRLFByBeAhtlDAwpRD6
         TLSw==
X-Forwarded-Encrypted: i=1; AL+hErEEGCgv1/6iWwiBNsZ6l+Va05Jt8HwGoEaY3bGyAICgqhzAzmZPW/ZZjK+UCa0CWOo1VvXmaDBhZQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHQWsLoN2lOkzwf409TQgShPzHncyfPe7mosaMBVUglYrhpwlkl
	3FmGZNvHBIIzaC1W+lNb3V8QCbotEMlg2ynxywcgAAgizqTDszGaxO8=
X-Gm-Gg: AZFdTZcf8FGNcWTE6LHo55c0hKtI7nVFSSBmlmYiNpuhvYvH4GlNZw2mMfzbaP6xeoL
	OJCLhmGgMxL2rm1s9fc3aYFHtVkyfVWrQwkVZlAg3z209dvrmDVAW9zDnfx+yqc6vM/Lue7Kf0h
	kjHqsIqIcaLCkNLmv8pCn5cgBOgAkryRqSBnZrqRSeM0j7T+8eI8Tjqlw3FOGtf4raEshW26p5m
	YnIraStEgVMg3tRaS4QNlaM1Ew03QOu6BeteHhTqpXKC6wmjePvQFt/9n9A7faj+VKVrqhrXYTk
	olZwwvCmBZwwg8WYKijo9hMPKNBCKEcPf0V6SNs9aArZpJCf3Hcq9gJDVqSpe86yvSLhRWYRlwh
	nK+D1xrpeuiQMvPqhaOii1yHabyP2t+NRdwF7XgSm2HCNCGqzYc7q9f/2QxU497FOUeJbczcfKm
	NDc3Ki2PT8tPKVQ61hMdypRWSzIGcsBz2U7qG7KxeB0ofescXZ7rsMHAS/q64m7LELFzmXem0m9
	8j9VCBJgN7E657e0mic2As9DwMq6Y1H9Das+fDGfRtVSv/rl+czlfApEf90eMekl7QTh+WzzGwY
	YoFztC459qq0+Q41iUZAApdRqxdcZ6G79Y8iQd7kTRibTuUPNhUSP3BPXaj8bllLHKMe
X-Received: by 2002:a05:6000:4605:b0:4a8:e34e:133b with SMTP id ffacd0b85a97d-4d422573ceamr11560129f8f.0.1796580382435;
        Sun, 06 Dec 2026 10:06:22 -0800 (PST)
Received: from localhost (195.red-80-39-33.staticip.rima-tde.net. [80.39.33.195])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm17741338f8f.28.2026.12.06.10.06.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:06:21 -0800 (PST)
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
To: 
Cc: Xose Vazquez Perez <xose.vazquez@gmail.com>,
	Martin Wilck <mwilck@suse.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>,
	DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: [PATCH 2/4] multipath-tools: hwtable: add IBM/DCS9550 and fix comments
Date: Sun,  6 Dec 2026 19:06:08 +0100
Message-ID: <20261206180616.14231-3-xose.vazquez@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206180616.14231-1-xose.vazquez@gmail.com>
References: <20261206180616.14231-1-xose.vazquez@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Patchwork-Bot: notify
Content-Transfer-Encoding: 8bit

Cc: Martin Wilck <mwilck@suse.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>
Cc: DM_DEVEL-ML <dm-devel@lists.linux.dev>
Signed-off-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
---
 libmultipath/hwtable.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/libmultipath/hwtable.c b/libmultipath/hwtable.c
index a290ff81..641dd134 100644
--- a/libmultipath/hwtable.c
+++ b/libmultipath/hwtable.c
@@ -710,7 +710,7 @@ static struct hwentry default_hw[] = {
 		.prio_name     = PRIO_ALUA,
 	},
 	{
-		/* FlashSystem(Storwize/SVC) NVMe */
+		// FlashSystem NVMe (Storwize/SVC)
 		.vendor        = "NVME",
 		.product       = "IBM[ ]+2145",
 		.no_path_retry = NO_PATH_RETRY_QUEUE,
@@ -774,9 +774,9 @@ static struct hwentry default_hw[] = {
 		.no_path_retry = NO_PATH_RETRY_FAIL,
 	},
 	{
-		/* (DDN) DCS9900, SONAS 2851-DR1 */
+		// (DDN) DCS9x00 / SONAS
 		.vendor        = "IBM",
-		.product       = "^(DCS9900|2851)",
+		.product       = "^(DCS9900|2851|DCS9550)",
 		.pgpolicy      = GROUP_BY_PRIO,
 		.pgfailback    = -FAILBACK_IMMEDIATE,
 		.prio_name     = PRIO_ALUA,
-- 
2.56.1

