Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606841;
	b=p9IE0AFmG8u4gtAlj4GT4pviKCKym/KOMmCTTqOITGWnmGZ+Su4AX6wTa8GPc1GMR5Gx
	 AH3Rft/L/ee35pSg7vGKvYwgBDDrKXEDnbXzR/fo4kfapNIb/yMtQ+YStqquM6Q7RR7mG
	 lEM/BecUK/jAYYeesLxBzRdCAd/ErXsVicFRk0CyoYKrlzL/WFzAUgcO/4OlsCg6F2b03
	 XgOFITO8ILuwDzyUZGd/aFe9DllBRENl67BlkjzSLGaHQUKwFvEfkXlF6+WMu4ENyhqyy
	 JMmhRG0WljUd9HY4xyLvAA74aFCjYaqqd4bhrCf3ITTrfsMjLnuojKRdPNR+qRnWqYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Patchwork-Bot:Content-Transfer-Encoding;
	bh=PV2k97F2ycwVmi6yaX7oP6cQ5kR4MFMMKsPfuRxFZzM=;
	b=mPvwH//j60Ct5khqTJHeIqFzsJ7ksNJgw2xdQMPCTQpN9q6OQaFwAOhHqDC0uon+qTQ4
	 A6J5rJYp6wRou5d+ZK8Eg6GjmfW4C5xT0+GcGCkwKWv1ZGLj7dEGpQe+5VIttGr18t0PG
	 Q3i1XcYN3XsE6fMZwsh2/di3aVzI+fIKlk35jEZFb2FIFwd7Gd6cjwTDDJ1HKHf3elb5z
	 RZUytF64nnGPgaKyyeY4uE7YtQ7VQNCOWxKb4kociK2WuzT08ZGglSMuEwp5gorlDHQgm
	 UqN4GGKT0QAdqH9Xdo073Ra7jvqCzabJd1mvpCXVOGeHP7of3qK5MH8hxU6HjJW1i7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTDJKzcl;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E36606B13A
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E36606B13A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTDJKzcl
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87040a20bso244485a12.2
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:13:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606825; x=1798211625; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PV2k97F2ycwVmi6yaX7oP6cQ5kR4MFMMKsPfuRxFZzM=;
        b=QTDJKzcl1Si87HUKfzX3y8Hq8EzvSYqIsoI4YCX2JnJwo208mAVGG0y33HdDNFbtFD
         D91EenjIPV219r0h7wnPyIx30/kGXyFd0Sp8pozQRvwjH9mdXEdkdPC8G9ntsnxelMh1
         HZ2obYmVjTuu8GVt3Aj047NPvrfO/WOo7lP/rf8q9FV2IfABIpAR45mo1GSzW6VcRmaW
         y1srA4ehe51DEgFYFc686Dmf31Rvw6tBA/n6V5FcZszT+PQfbY7PHYHJcph51KC26e8g
         BrElWcjcccB9SN6HvLSafrV9UEcKLREkrrrsxpb6wECs1wgGWlyiRS0fZ7cjatiYl55V
         VQpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606825; x=1798211625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PV2k97F2ycwVmi6yaX7oP6cQ5kR4MFMMKsPfuRxFZzM=;
        b=i9V7edpQUvQfvcjcJCO4AwqgY+AHHnvgfnJVEZ6SOSoCtXxO96Kg80iYv7yNPVHFyy
         qEyJqGTWZYgqejDgwFJl/Ks/c+YLNMxN49l3B/j7mwj0MmbLabrfYfOHOhMbuiy9zMF3
         kvHnkwpUGniFfRuNNEPrzha7GGadJdOv8iYd4MZxOUbx8eu2NZft323JCDvTQcVI1jx2
         yNEphndS7/GYnXiK7oBVI3xpK1WwKEo3ff58YpkBV/rP4jKIcaTWqupGXKt9+o/QeF4J
         KYUP3TEUYyAlNspMAxPAB0krbEPQybbp4I4YigXdTcHHv9EHy1Lrg3q2+oclFEJmuofB
         pzdg==
X-Forwarded-Encrypted: i=1; AL+hErFGb8BTQYMorWoOpSClpWBK/rWTFjsuJ44yjxhDO9TEO2sktcjahkUJsdWQ1lhWO//8yjd8GeuyKw==@lists.linux.dev
X-Gm-Message-State: AB4q+uECURlASc4/r2eAQDeL63gJhC3CsFGil1DOD4WP1QJJvzlFMmf2
	9KjA56PNCwlJVYfVQpH6kgTj+R7g07AnQBLK/QGeQ5gDoFnEPwsj2Eg=
X-Gm-Gg: AZFdTZeBBjUltWvLDtvIVxAZhBlvkGCT51XX9DE+W+TVcfFYCUBrXKWbvUCrclXxQVa
	ttfmEdOzXJBS2xVceCV4kh1lQbY+fYBKu11X36RoJKSwq2PtdfhoEn0+BMW8WodDwfaKWY6eRSd
	1a5/yjW9Mr3xtWSR4WBsSWOuY90opcdXmwaf4M3OfXydaWoLR5r5IqiA/Y6gx+4igAK+tTMN/on
	a/SmHvbwwquZp15ROVGk9p4XeIZb7Go7aPRtZgIzIzL3/k5V7kWXrTSok+WJvZpqedzp/L7Il53
	5Isn+0Jmcl5UP53FTUePaDtc99zuF2oR1JyIUZyC4CFK3Tuf809d3R0zIaLHvXZMsKu0cpOTLV4
	7wIqXAcnzLyckCybaMD0K3dmYq3ubiBTwjDLxII7dtpe/1G7j/X6cVIs7QuHfpg7lo/Wvd0tYhr
	ezyUoSIWtlVZGZu0ayMqs/uyAG2TooDZv9AK8/98DThOp4pY8bJd+MU0GsnuZhbYCiUPOJ9Rro/
	6v45ipqq+Np5hlI0hLibIpC0Mf2KN/OJ6zb1Kn4gPxSX+PUZKaD+r58Rqe+2YhbIuk0RLAZPHt2
	BrA+ecjFUbq8mEH5/JwLVfK2Nd1XORgrspyxhW779joFWZVvcPTUPykx7K7nGXtguSdl1U/+vpM
	gl2zrHii4+T+bCjM=
X-Received: by 2002:a17:906:d30b:b0:c56:c089:5176 with SMTP id a640c23a62f3a-c56c0895cb0mr197121366b.0.1797606824904;
        Fri, 18 Dec 2026 07:13:44 -0800 (PST)
Received: from localhost (25.red-80-39-155.dynamicip.rima-tde.net. [80.39.155.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c673sm19113003f8f.26.2026.12.18.07.13.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:13:44 -0800 (PST)
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
To: 
Cc: Xose Vazquez Perez <xose.vazquez@gmail.com>,
	Martin Wilck <mwilck@suse.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>,
	DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: [PATCH 1/5] multipath-tools: collapse double spaces after periods in man pages
Date: Fri, 18 Dec 2026 16:13:29 +0100
Message-ID: <20261218151340.13534-2-xose.vazquez@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218151340.13534-1-xose.vazquez@gmail.com>
References: <20261218151340.13534-1-xose.vazquez@gmail.com>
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
 multipath/multipath.conf.5.in | 26 +++++++++++++-------------
 multipathd/multipathd.8.in    |  2 +-
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/multipath/multipath.conf.5.in b/multipath/multipath.conf.5.in
index 892d647b..f00023e0 100644
--- a/multipath/multipath.conf.5.in
+++ b/multipath/multipath.conf.5.in
@@ -285,7 +285,7 @@ of the device node name (e.g. \fIsd:ATTR\fR matches \fIsda\fR), and
 \fIATTR\fR is the name of the udev property to use for matching devices.
 .PP
 If this option is configured and matches the device
-node name of a device, it overrides any other configured  methods for
+node name of a device, it overrides any other configured methods for
 determining the WWID for this device.
 .PP
 This option cannot be changed during runtime with the multipathd \fBreconfigure\fR command.
@@ -662,7 +662,7 @@ The default is: \fBno\fR
 .TP
 .B checker_timeout
 Specify the timeout to use for path checkers and prioritizers, in seconds.
-Only prioritizers that issue scsi commands use checker_timeout.  If a path
+Only prioritizers that issue scsi commands use checker_timeout. If a path
 does not respond to the checker command after \fIchecker_timeout\fR
 seconds have elapsed, it is considered down.
 .RS
@@ -912,7 +912,7 @@ The default is: \fByes\fR
 .B force_sync
 If set to
 .I yes
-, multipathd will call the path checkers in sync mode only.  This means that
+, multipathd will call the path checkers in sync mode only. This means that
 only one checker will run at a time, and that multipathd may pause operating
 while it is waiting for a device to respond. This is useful in the case where many
 multipathd checkers running in parallel causes significant CPU pressure.
@@ -943,8 +943,8 @@ The default is: \fBno\fR
 If set to
 .I yes
 , multipathd will do a deferred remove instead of a regular remove when the
-last path device has been deleted.  This means that if the multipath device is
-still in use, it will be freed when the last user closes it.  If path is added
+last path device has been deleted. This means that if the multipath device is
+still in use, it will be freed when the last user closes it. If path is added
 to the multipath device before the last user closes it, the deferred remove
 will be canceled.
 .RS
@@ -995,7 +995,7 @@ The default is: \fBno\fR
 .TP
 .B san_path_err_forget_rate
 If set to a value greater than 0, multipathd will check whether the path failures
-has exceeded  the san_path_err_threshold within this many checks i.e
+has exceeded the san_path_err_threshold within this many checks i.e
 san_path_err_forget_rate . If so we will not reinstate the path till
 san_path_err_recovery_time. See "Shaky paths detection" below.
 .RS
@@ -1008,8 +1008,8 @@ The default is: \fBno\fR
 .B san_path_err_recovery_time
 If set to a value greater than 0, multipathd will make sure that when path failures
 has exceeded the san_path_err_threshold within san_path_err_forget_rate then the path
-will be placed in failed state for san_path_err_recovery_time duration.Once san_path_err_recovery_time
-has timeout  we will reinstate the failed path .
+will be placed in failed state for san_path_err_recovery_time duration.
+Once san_path_err_recovery_time has timeout we will reinstate the failed path.
 san_path_err_recovery_time value should be in secs.
 See "Shaky paths detection" below.
 .RS
@@ -1074,7 +1074,7 @@ The default is: \fBno\fR
 One of the four parameters of supporting path check based on accounting IO
 error such as intermittent error. Refer to
 \fImarginal_path_err_sample_time\fR. If this parameter is set to a positive
-value, the failed path of  which the IO error rate is larger than
+value, the failed path of which the IO error rate is larger than
 \fImarginal_path_err_rate_threshold\fR will be kept in failed state for
 \fImarginal_path_err_recheck_gap_time\fR seconds. When
 \fImarginal_path_err_recheck_gap_time\fR seconds expires, the path will be
@@ -1124,7 +1124,7 @@ being reinstated until they have been monitored for some time. This can cause
 situations where all non-marginal paths are down, and no paths are usable
 until multipathd detects this and reinstates a marginal path. If the multipath
 device is not configured to queue IO in this case, it can cause IO errors to
-occur, even though there are marginal paths available.  However, if this
+occur, even though there are marginal paths available. However, if this
 option is set to \fIon\fR, when one of the marginal path detecting methods
 determines that a path is marginal, it will be reinstated and placed in a
 separate pathgroup that will only be used after all the non-marginal pathgroups
@@ -1350,9 +1350,9 @@ The default is: \fBno\fR
 .
 .TP
 .B auto_resize
-Controls when multipathd will automatically resize a multipath device.  If set
+Controls when multipathd will automatically resize a multipath device. If set
 to \fInever\fR, multipath devices must always be manually resized by either
-running \fBmultipathd resize map <name>\fR.  If set to \fIgrow_only\fR, when
+running \fBmultipathd resize map <name>\fR. If set to \fIgrow_only\fR, when
 multipathd detects that all of a multipath device's paths have increased in
 size, it will automatically grow the multipath device to the new size. If set
 to \fIgrow_shrink\fR, multipathd will also automatically shrink the device
@@ -1856,7 +1856,7 @@ the values are taken from the \fIdevices\fR or \fIdefaults\fR sections:
 .LP
 The overrides section also recognizes the optional \fIprotocol\fR subsection,
 and can contain multiple protocol subsections. Path devices are matched against
-the protocol subsection using the mandatory \fItype\fR attribute.  Attributes
+the protocol subsection using the mandatory \fItype\fR attribute. Attributes
 in a matching protocol subsection take precedence over attributes in the rest
 of the overrides section. If there are multiple matching protocol subsections,
 later entries take precedence.
diff --git a/multipathd/multipathd.8.in b/multipathd/multipathd.8.in
index 71228fac..e848c74e 100644
--- a/multipathd/multipathd.8.in
+++ b/multipathd/multipathd.8.in
@@ -118,7 +118,7 @@ other commands must be issued by root.
 .PP
 It is possible to change the sockets that multipathd listens on. If
 \fImultipathd.socket\fR is running, multipathd will use the sockets it listens
-on.  A maximum of two sockets can be defined by \fImultipathd.socket\fR, and by
+on. A maximum of two sockets can be defined by \fImultipathd.socket\fR, and by
 default it listens on \fI@ABSTRACT_SOCKET@\fR and \fI@PATHNAME_SOCKET@\fR. If
 \fImultipathd.socket\fR is not running, a single socket can be configured for
 listening on by setting the \fIMULTIPATH_SOCKET_NAME\fR environment variable
-- 
2.56.1

