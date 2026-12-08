Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754821;
	b=kipk1VUdPJ4hIbkWhxWLClG739CSZj0vTVuKW1HJx8p3Wjp1GWHYro/N2nu+02D8lbky
	 vaqnHLU7ddTc6O4ovJH7yrgkKa0ZZIj1ivtvsctBLiQWcmgBf1XgJxG5L2C/rn/SeGbYw
	 gggZg0GzgfrxwR4JaA+lrB1eA6loR4JJWZHPoF9c5bf2yCiPFhe7xzbSraSj16V7cy3Vn
	 75mwa9AnPCXenPDgi5Wh0JSKGE0hzk3xTATRi1Z1g+oEE22R8H0wpoSZ1oXSxsOxGq1mv
	 tk9yGDSqjvefAPUZwgKESFIPJEeaJGHLEGqJYKtX5Ub7L9Y3Mu6MZizfIpfJXNBx57Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754821;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=mQ+KjChBI92ak0BhgLsSt3IEWSk7Hs1HAV8YSfgzoKY=;
	b=5YEwdw4A7DRSCOv54QJ0ZaEmlNMQ7XWUo7tF/ocJZCl9U16fwPsmE1u3fmKuolx295W5
	 w5esX0wzgtLFTiH3s6hZqb+naClSwGAgtYp5yTfTQBPb9vvNlD29mNUwE8xBZscKCv348
	 guwGd9bPLPksBaMduzMyVdt5K0o3Su6KdQkr4MrPObNNNQawI9WpyKawQMXpIY5FmpMbj
	 8vd2vTmnCKfM/sV3eNeH7zmVttrQZFHfU/UWgzw4J/l6b/zAR3D1tZ1ugZw3Pg2Nuwnoi
	 DwerKNHg025dnahPxYgvl4l9ukDmRt3HDiJGwitiBgLH7rtAiDY9/WKD9Ap1LBQD6wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="A6x/4SbA";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E310D606A31D
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 18:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E310D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A6x/4SbA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796754821;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mQ+KjChBI92ak0BhgLsSt3IEWSk7Hs1HAV8YSfgzoKY=;
	b=A6x/4SbAUHKkkH8LlWqf127pAAAQrzbjD9EGPKSA33mdjrk2+hZc7E/XGuYbmdXfru0+uX
	lR3Supitce3o8t2u7w1zD4RO4RJBf2aOJ5kOOaPbKnNftA18nESuBrCCpfEbfRA3WG6zrP
	MLtBlYjFA3YuweAI95QWa3wbnCBfTsc=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-63-OtorNN9cNTiBc1Sevjkctg-1; Tue,
 8 Dec 2026 18:33:37 +0000
X-MC-Unique: OtorNN9cNTiBc1Sevjkctg-1
X-Mimecast-MFC-AGG-ID: OtorNN9cNTiBc1Sevjkctg_1796754814
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8454B1987B34;
	Tue,  8 Dec 2026 18:33:34 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 43AC61801419;
	Tue,  8 Dec 2026 18:33:34 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6B8IXXpO148650
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 8 Dec 2026 13:33:33 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6B8IXXx9148649;
	Tue, 8 Dec 2026 13:33:33 -0500
Date: Tue, 8 Dec 2026 13:33:33 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <mwilck@suse.com>
Cc: mwilck@suse.de, Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev
Subject: Re: [PATCH v2 2/3] libmultipath: unmangle WWIDs if necessary
Message-ID: <axhNfWoIReK4n8L2@redhat.com>
References: <20261006204530.993731-1-mwilck@suse.de>
 <20261006204530.993731-3-mwilck@suse.de>
 <axdY6M7MldfU5qkB@redhat.com>
 <d71b817e74c704ab626c529c25100d901d71d902.camel@suse.com>
 <axgsk1n2LtJL6GEz@redhat.com>
 <dc599d37ee7df55b21ad8c503d2e19485ee58b09.camel@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <dc599d37ee7df55b21ad8c503d2e19485ee58b09.camel@suse.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5dSw9lFCU2oOuwAc7ecqomUdyurv4YSFMNKx_DIhXKg_1796754814
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Tue, Dec 08, 2026 at 06:33:09PM +0100, Martin Wilck wrote:
> On Tue, 2026-12-08 at 11:13 -0500, Benjamin Marzinski wrote:
> > On Tue, Dec 08, 2026 at 03:02:42PM +0100, Martin Wilck wrote:
> > > 
> > > To the best of my knowledge, the two cases will both not be
> > > unmangled.
> > > I will add a test case in tests/wwid_unmangle.c to demonstrate it.
> > > And I will change the code not to print a warning at level 3 if a 
> > > character with bit 7 set is encountered.
> > > 
> > > Let me know if I am overlooking something.
> > 
> > Nope. Brain fart. The actual difference would be that a WWID with a
> > \xHH
> > sequence would get unmangled, unless it also included an unmangled
> > multi-byte utf-8 character (possible with scsi_id, but not sg_inq).
> > Right? Or am I still think about this wrong?
> 
> It's mind-boggling. I hope this table gets it right (orig: original
> string, udev: mangled after udev processing, mpath: unmangled by mpath,
> dm(device): device name mangled by libdm, dm(user): device name
> unmangled by libdm again):
> 
> | tool    | orig    | udev              | mpath   | dm(device)        | dm(user) |
> |---------+---------+--------------------+---------+--------------------+----------|
> | sg_inq  | X,Y;    | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X,Y;     |
> | scsi_id | X,Y;    | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X,Y;     |
> | sg_inq  | X→Y;    | X\xe2\x86\x92Y\x3b | X→Y;    | X\xe2\x86\x92Y\x3b | X→Y;     |
> | scsi_id | X→Y;    | X→Y\x3b            | X→Y\x3b | error              | error    |

To be pendantic, scsi_id unmangles everything that it doesn't accept
as-is to '_':
(https://github.com/systemd/systemd/blob/main/src/shared/udev-util.c#L416)
so this one is actually "X→Y_" in udev and works fine... unless there's
a device whose WWIDs only differ in some non-whitelisted character. But
that problem has always existed and extends beyond multipath. If such a
device actually exists, I kinda feel like it deserves to fail.

The only problem is if there is a real \xHH sequence returned from the
device, like below.

> | sg_inq  | X,Y\x3b | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X,Y;     |
> | scsi_id | X,Y\x3b | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X,Y;     |
> | sg_inq  | X→Y\x3b | X\xe2\x86\x92Y\x3b | X→Y;    | X\xe2\x86\x92Y\x3b | X→Y;     |
> | scsi_id | X→Y\x3b | X→Y\x3b            | X→Y\x3b | error              | error    |

This one fails.

-Ben

