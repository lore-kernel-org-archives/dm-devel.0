Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580380;
	b=pmBCSuZEYJ8nb7E/dH8itYf3iAsW9W07qbXCwii7ETDnGv/dnND7Wy/Jor+SnnWITPM2
	 2lP1N7mm4avd9/eeloQFRBLPEnbwQEA/VeOC3HAPybu6qxOhB2b2LjNBT6c6DVsimSdMv
	 Wdy464twGYIbQm2kJqdhOLFTDVg4ZlnrYX8biPMWaNi3RmMnh/3yOq/3p1MUm4zXxli+h
	 AFCuEwRl4a71/73W8clMg8RNwo3WI6S2H4ttzX2pdywc2GGxAoGz8gnc6kh8ZHnrcaVmG
	 vRPO7dH3VMrU76azt1BSJ9etbd1auaAqRToxDe6+dkquT73lAkYfbQKVHlMOkZUphow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Patchwork-Bot:Content-Transfer-Encoding;
	bh=aCUHh3tpqipciAHk8LFTBxKrJYZ0HJ6UYpeiwCiBAAY=;
	b=zrVl62yTlb4ZTmXEAdijQOlypfuOWEa61nwCI/AvhMZEUYf0otWOAslx+BUtQxjQyQDp
	 XcG8CXdlq/wvB++3//A0AIhxhMQgc4y+Z15EIeuNkIbd+iwr7wrVW0K0jmMq104LNIwEE
	 qJJLEUi/ONet3itS+hZ/zLJlJoyiwrZQGfWYRjjROPP18c6ddoVVrGbqpzMNv4WjzCtm9
	 GCw3vUbxfCgUb9b34Preu0eQoqjEzLy7e3SWu6Yu1v/MPtVHLSYFE8TuvAAEi8bopoanJ
	 MC8lJEMO1p6gMXYYFbbAF6Bxu/TpMWGmTQQh9H8Sb5OyHLzNKPN5AI+0PKX1sAslpWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRZusGBX;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B8A606A31F
	for <dm-devel@lists.linux.dev>; Sun,  6 Dec 2026 18:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B8A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRZusGBX
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a511d8a394so321646f8f.3
        for <dm-devel@lists.linux.dev>; Sun, 06 Dec 2026 10:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580378; x=1797185178; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aCUHh3tpqipciAHk8LFTBxKrJYZ0HJ6UYpeiwCiBAAY=;
        b=BRZusGBX+euvcX6hG1HCsae8F2nXt1g3Xx63/nv7O/tJsNe+r+xEUaVcDijIgcGraO
         eF+VUpzGxz+B/2yqBLN9+f/CjbjOKQ3Mkl+OY0JNcr6kaDERsncEGssMCt89JGXnMJR2
         6diJPLmB4oeqkOOzcmaGh5p/ZNVxaZg/FJIBBCDPZD7sZqpobFmq/9sG8verL8PYrMMM
         ieatKlf35ZFQ5MO3m4I/EiTsNFcbzdacgMXEX1cmzbjhaoDE/WSCVvghLmAgWrJuv1QY
         Ye7YuBOgj4LMHfUvoy1hYy4ow+MoPlxS69CpR80TnX/lCJ/zSMNK5KCEQmg5kDmxqhOv
         yfOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580378; x=1797185178;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aCUHh3tpqipciAHk8LFTBxKrJYZ0HJ6UYpeiwCiBAAY=;
        b=WkNqKHF+y9nqZzYGWtSlB8cL71zo9CCNiEYstYMqudsbDEf/Vz+a+Wdc6iiOBg2UhF
         T65Wbnu37JbXrFEScL12I7aDm1OOa2BcTUr9QocgZA6MtxjkI1/o/1OD9CRcBRkkP2yu
         o/afTeMCqdCS+PvOOifhzTfu8gVLQ1JMz7ALbAWiwIkcD2RC7IPrURkeiR0uY7KSQYvu
         AvNBcex9qCVgzWWKxAG7tI+i4vabBj4xBJzdcF1/lqgGk2NIYzKqIGeNdUMn3yMM9Xew
         QvOp4gpvWnZ3AwnRY8B5PdPVovq5gUF1BcQ8GMH0fkPdgZ3uh62/rQ1gRVsyoMF/g0sK
         lqyg==
X-Forwarded-Encrypted: i=1; AL+hErEaQCCdIP5u75u2wvjvG4rVnaGesK2zRHcfbeTz4qlEcM3Z+170WtA1CZCs5CrklBqRyxjT9zUToA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+F4ITpBtuNXUAimW+xd0Js3XD+U2uWkr8B9c30c3g1Cb+UA6aN
	ZzCsPEGCJ0qyHFY49wDP5CTCWjbZ3wSDb4lM0vR2Gi5peQINKX+06HE=
X-Gm-Gg: AZFdTZeltBdM1mBVOl8yvCpyryIqdN7EXFtwv1oinr3eabBu9RzwZ3K+dLgbkExlg53
	u2k8VL8NfNQkN1V70uNIunk8lReMwCeqqi+cTjb6bEZMOssjkxs/Ytep+T4qMro3ovYhK8xSkuR
	wxaH24BVTYl5RJZnbxvmZLJTOC16Lt3QvQrkbN+RXYXsWGyJZ6G+2oxQtZo3y5UCdcWk0afGqxz
	vieRT7BhNeZfGefMpXH7gSuh/p9SZQDKqJ094Bgb9Nh7Q50L0ee9E9E+E9YqwFI0ItkAMDUv9fw
	WYqhKv53FbDJPIuxb/ZmA+B7kTQA/EUiWXoi+cWlQlvPu1aYPcTp2wIFbarBptOHniP22gOZxwP
	Ad4scKlaJNp2KpMIScdMqmixZKbFCIuRC9HrEHnnhi9Ntfn+mevc47HdjwbhWAi57IDBBcyMKm/
	hb+zNT4P1OGRfJEQkWzzNsFPcZQAkMWH5yvtqaLjAw6maHkh7hy5yYLOHPhpFoEZMNVjd+hDoED
	eRUdFRNSL/FI/GP74tJKT7KB5jWXFRa8H1SgbuRPMg+gL/PUJiAY7In/S5DOQxO8wlneC8zy/+2
	7j2espIAH3qHbcHsLQoG6gebhU+5Kwv2vIlBTuMIeR83VVBeaXAPVGAo0vGESMVDK8gF
X-Received: by 2002:a05:600c:502a:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bbf109d05amr123831385e9.1.1796580377950;
        Sun, 06 Dec 2026 10:06:17 -0800 (PST)
Received: from localhost (195.red-80-39-33.staticip.rima-tde.net. [80.39.33.195])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm306199305e9.1.2026.12.06.10.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:06:17 -0800 (PST)
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
To: 
Cc: Xose Vazquez Perez <xose.vazquez@gmail.com>,
	Martin Wilck <mwilck@suse.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>,
	DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: [PATCH 0/4] multipath-tools: hwtable updates and multipath.conf.5 fix
Date: Sun,  6 Dec 2026 19:06:06 +0100
Message-ID: <20261206180616.14231-1-xose.vazquez@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Xose Vazquez Perez (4):
  multipath-tools: hwtable: add IET/TGT Linux SCSI Targets
  multipath-tools: hwtable: add IBM/DCS9550 and fix comments
  multipath-tools: hwtable: add and reorganize DDN EF Series (Dot Hill)
  multipath-tools: multipath.conf.5: fix path_grouping_policy description

 libmultipath/hwtable.c        | 24 ++++++++++++++++--------
 multipath/multipath.conf.5.in | 20 ++++++++++----------
 2 files changed, 26 insertions(+), 18 deletions(-)

Cc: Martin Wilck <mwilck@suse.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>
Cc: DM_DEVEL-ML <dm-devel@lists.linux.dev>
Signed-off-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
-- 
2.56.1

