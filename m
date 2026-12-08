Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753529;
	b=nbowVtKzf1EV1T8hrqPUDYxUHdIyrM/ovjrqTvxghijV8qQcfcWWLoxAOfCGvmAPYbaf
	 bA/UuBGTveSz6fuSedNKlNDHZd1G278VqFFw876zvcBqR+mst7ns5BaaMeg9DHipOdYkT
	 vo35kS793h8mUG1irwzA1Xh/T0bt6jOycoOmOoIw7yIpjT9nggZvaDD3cxvVDgeoPHXjM
	 KEBQhA/ULBkGDLRwrEqAoI9eTjgz5EPQTtj3D7dSaegP5BPwUDPqjrW2E0ZrmHbYfyz4S
	 aA52ZoWgUZrbxMTEfpn53LFcPK3U8/yh2pxYd4N8tGehFMHRA4fro+bqJZn9PiU5KEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xrZfRqP9mpinaR3/b8alMNaACo8rgxvQbakhw8iOLk8=;
	b=0x76ZsnbL3Mq1dSMxTLThN/ASDyMKnxCfMzC4y72V/6bAhMhb9fnt3ij87ZDerpUWoNV
	 pbGAiGzME6fd7cP2KI37RErkYxp/rdfuuPHKAAIA6b7SIVAtckkHt0Vv0g9wdJ7DOGu4/
	 OJceRwAzszJhpm2A183OcKM3RZnJxWezB3cP/9v/VN4fp+QQlQY9xUV6cDpYOkn4bcmJd
	 ND1Hh4UhztrJ9FcswVQdSU2wQ55a9Mo+vuIELFY8vgA4UjAH9QqPUourMTdBnwiScr1LL
	 te+6CKPg5j9WIbvwtXox9+iXQMGVzEsOELWiUKw9vM/XgltrIVn1EOCnrRYc5T95X2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KF+Amf1L;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B0C606A31D
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 18:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KF+Amf1L
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso217975e9.0
        for <dm-devel@lists.linux.dev>; Tue, 08 Dec 2026 10:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796753527; x=1797358327; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xrZfRqP9mpinaR3/b8alMNaACo8rgxvQbakhw8iOLk8=;
        b=KF+Amf1LLYZGb5wb1g/j9irJ/KYc6CgnJhXG/rDe4pbqTxQb5CQN+l7OL0V2fh7kb7
         Rw5H7SwyJKP7eK9McTBdtHRlBF5gy/cgiOwr9xfospBV5UHfR7YreKziTwLhzOabBVb9
         3GeV0vBScn4dAS2Z8V42W2EsgfQfb6G/RIx0BcFf2TI7Eq3sDj+8tju27GBK7Flxgtdl
         5WXVLWADcckhrbrv2ql65yqCLA0QGFci4doAtng7KFd+IKp5jovCGlFcB07QxSEBO85O
         vpqj5IC98F8KpT7+B9Z43mBWlb7sHpv3kdBGqo33uBgHkcKhhux6sGPQMwIrIiJlfAnm
         HatA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753527; x=1797358327;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xrZfRqP9mpinaR3/b8alMNaACo8rgxvQbakhw8iOLk8=;
        b=T1dErEYCZ3xMUL3PdP+9kma/EhfSD3xpal6oxuIeBRG100hXdP99wL/KS8IVMlFMHN
         CzFP7Lx6fnqe7yhMMs5e8sAvHgLc053DtIASnaDZAp+OmK7jIL6X37iIhPokwmlvb4xn
         JQh5ShFi5OOFszXJh4oOxEhoBnHzJYxzG2EOTo+1F2ASMP+C7Zp1J/6k19aSmJQU3AIn
         QhMkBiAPcDzJosj9yTfDcOUM6FelFf19jjdw+kEZX/nxaQ63b1TQbLn93CUJwWFv/mfn
         CfeWEjbgEpXnIO17xsPat+1PRYSJrUoyv5sESSlJCkz9JHaNAauAH3DsxQTpurRh0yKL
         QNLA==
X-Gm-Message-State: APuU4Z/xBtj9mJvj1H7khpl/rM/gSZRvooCa9IK87VT/No0do2SidHpy
	I4v0cNPEenT25Zu617yqIgjwSLxdLF94nKr5SqTEH9r1XuPwwhLTczurDnDrHmhZr4l4BFcIv9G
	IzH6Krko=
X-Gm-Gg: AZFdTZfr6aT3iSA9OnrekHxUroW+4ifeFaMZkcGu03HfEiywhUz9lB2/66pimutMkjR
	HCCbaKE+OXP3ZmXouxdEBxd0FrdwCzPznLF5dnK9iJOYFxlRMur804mwIjtgsxkQCgyHPC2AFcd
	mtNOuzJB3SUIqv189oHQlIZQa94taRtFVHG6ou3UPEQsFYpUcRFJKNjoo+Kb/6tMi7/JGQLSB2d
	ABscLMwuiLT6ISKTZiEI2/q6JQrg70LKToZ5/H3Qi2/QXDWeB49/6bkMHUqZyjzpv1LZy5J6JPf
	TAyoDydlwUsp1o3mx8+gJs0RNrX9Jn1G2kIwdqCeSXwfHcsfPd62u2oWtmjfvSEAJGgncfphE1Y
	QNADWcZGfsHfNmNIB/GXrN5pkGwA3cc21+DPoFYkHB0MkmsJq1x57mGzFQpmVtINZgWWARS7bxq
	ZecyTgA85Vs1Ox+z9w+Sp+bb3uGkXmyRUwdQIS6YQIhZBUw+VZgiYZt2oHIygwTKwMMy+FK7rpl
	Lmf40Kr/FtfJVW7Zxa2KXce5e8XcvSr0UBAgf5rLahQPrzn93STcKUOs73nA0A97EW8qepin/8x
	dNa1gNdg15gptg7sgjerJPrrpymEY3k3zy6PhA7qtuQfGnG+h8nmbmR/eY8QYXkiAfPOZJvVMOd
	0dZNcxYVaWQeGAnq18IT9th1f4PSxGjKwIkttsw==
X-Received: by 2002:a05:600d:41c9:b0:4bb:e1f0:1fd6 with SMTP id 5b1f17b1804b1-4bc0ecc433amr3730715e9.4.1796753526871;
        Tue, 08 Dec 2026 10:12:06 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc06c3adf7sm96975665e9.9.2026.12.08.10.12.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 10:12:06 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Martin Wilck <mwilck@suse.com>
Subject: [PATCH] libmultipath: honour DM_DEFAULT_NAME_MANGLING_MODE=none
Date: Tue,  8 Dec 2026 19:11:57 +0100
Message-ID: <20261208181157.322672-1-mwilck@suse.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udev's scsi_id tool uses a different method to mangle device names
than libdm. In particular, non-ASCII UTF-8 characters are passed through
unchanged, whereas libdm (and sg_inq) would mangle them into \xHH
character sequences. In the case of possible WWIDs that contain
either a mix of non-ASCII characters and \xHH sequences, or a mix
of non-ASCII and ASCII "forbidden" characters, this can lead to
a failure to set up maps, because libdm rejects mixes of "invalid"
characters and \xHH sequences:

| tool    | wwid    | udev               | mpath   | dm(device)         | dm(user) |
|---------+---------+--------------------+---------+--------------------+----------|
| sg_inq  | X,Y;    | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X,Y;     |
| scsi_id | X,Y;    | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X,Y;     |
| sg_inq  | X→Y;    | X\xe2\x86\x92Y\x3b | X→Y;    | X\xe2\x86\x92Y\x3b | X→Y;     |
| scsi_id | X→Y;    | X→Y\x3b            | X→Y\x3b | error              | error    |
| sg_inq  | X,Y\x3b | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X,Y;     |
| scsi_id | X,Y\x3b | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X,Y;     |
| sg_inq  | X→Y\x3b | X\xe2\x86\x92Y\x3b | X→Y;    | X\xe2\x86\x92Y\x3b | X→Y;     |
| scsi_id | X→Y\x3b | X→Y\x3b            | X→Y\x3b | error              | error    |

There is no perfect way to handle such unusual WWIDs. But if both libdm
and multipathd pass them through unchanged, the map setup error can be
avoided.

libdm does't attempt any device name mangling or unmangling if the
environment variable DM_DEFAULT_NAME_MANGLING_MODE=none is set.  Honour
this environment variable in libmultipath, too, to avoid the problem
described above.

Note that setting this environment variable may change the names and UUIDs
of maps under /dev/mapper and /dev/disk/by-id. It should only be used if
devices with highly unusual WWIDs as shown above are present in the system
and cause WWID mismatches. It is expected that this will hardly ever occur
in practice.

Signed-off-by: Martin Wilck <mwilck@suse.com>
---
 libmultipath/discovery.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/libmultipath/discovery.c b/libmultipath/discovery.c
index a03fc17..ec8d87c 100644
--- a/libmultipath/discovery.c
+++ b/libmultipath/discovery.c
@@ -5,6 +5,7 @@
  */
 #include <stdio.h>
 #include <ctype.h>
+#include <stdlib.h>
 #include <unistd.h>
 #include <limits.h>
 #include <fcntl.h>
@@ -66,12 +67,18 @@ size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char *wwid)
 	const char *src;
 	bool mangled = false, invalid = false;
 	size_t rc, len;
+	static const char *mangling_mode = (const void *)(-1UL);
 
 	if (!wwid) {
 		*new_wwid = '\0';
 		return 0;
 	}
 
+	if (mangling_mode == (const void *)(-1UL))
+		mangling_mode = getenv("DM_DEFAULT_NAME_MANGLING_MODE");
+	if (mangling_mode && !strcmp(mangling_mode, "none"))
+		return strlcpy(new_wwid, wwid, WWID_SIZE);
+
 	/* this might be > WWID_SIZE - 1 */
 	len = strlen(wwid);
 	/*
-- 
2.56.1

