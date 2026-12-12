Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049829;
	b=TXYIYfaIdnI70J8R0tno9IcV0UfTc2gniz5OmOwS3c8a9y0IT9Gi0fsfzMzFvGO+d6OI
	 eTfzPq/m/qSRvIGOtebGj8Sk2+Bcixm9Jo6rdEu2+q94IH1cLqLUdMHIs6Z68M25wtRfz
	 BGQ9Ga6Sz9dPXouTg8XYxCJXnK+RiHqSL7FwoVk1sjDCKyf3pMjXjpcmAETwICBL+Zjq8
	 0LoxuEap43zaac8nATNARHjCUvQEl7LFymyZxE32rHwb8VdzF/1qKCacAj34Clt8Ljh+X
	 1F12KpKukp0zRJguAa+nr5eveNj1WKMNqaOfgDMhfte6XwuZXBeTZBYe5UZKN77X4UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049829;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=SrHJ4Ud/k+WNocaeAwSxRqEFm6WwbbSXg1qyqXQEMNQ=;
	b=bHvkg/kJNRVpsR9MkyIzcQVcFsTm+eymTiQmXb+TYTUprERg39kLV56v9aS4VrnI8vgL
	 oMimSgoMBLgklGYLD3Iw9YTrSDrjYfM0bowJb9my1m7nER+6zvVsb6hP5BcKnyqFK1VoX
	 wF5+2RUJSgiR1IumDh4XsRISR0SQm4aCngfIWu8lImt3gtpeqCgqPDHmXRtZz238TfTlm
	 38PZwJxnZwsRlXnwBU2BJJHIOmFnLCOTbyv+oN3fm7TdH0EwwmCmOWy6XvKtflthfW6OY
	 XWVTe2E88MncVLOBT6wXvC/LrOa2k4GXItamCsSuhniwQgLZsucMeW+Xsx+avO4Z6PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YSZalar6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C26606A31D
	for <dm-devel@lists.linux.dev>; Sat, 12 Dec 2026 04:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YSZalar6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797049828;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SrHJ4Ud/k+WNocaeAwSxRqEFm6WwbbSXg1qyqXQEMNQ=;
	b=YSZalar6I5tFJYYm+720fAf3kjWbbGErCAAOfYabnldiGGZJzDjw1VFrpALKTdaAywGWIb
	bi9aBA8R6H2AW7muOqdbrcV1DiubR0WCq8zm9GydxGpEM0GEVKoZz/wnoOMGxmjGySr4m5
	Joz9nLJI11KTwh7yl26g7qk68Gk6mL4=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-99-GAN9lsLmNYWm43lChKhIQg-1; Sat,
 12 Dec 2026 04:30:24 +0000
X-MC-Unique: GAN9lsLmNYWm43lChKhIQg-1
X-Mimecast-MFC-AGG-ID: GAN9lsLmNYWm43lChKhIQg_1797049823
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 29BC41956096;
	Sat, 12 Dec 2026 04:30:23 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E06A21800257;
	Sat, 12 Dec 2026 04:30:22 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BC4ULH33464113
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 23:30:21 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BC4ULeK3464112;
	Fri, 11 Dec 2026 23:30:21 -0500
Date: Fri, 11 Dec 2026 23:30:21 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev, Martin Wilck <mwilck@suse.com>
Subject: Re: [PATCH v4 4/5] tests/wwid-unmangle: add mangle/unmangle round
 trip tests
Message-ID: <axzN3cuyaRZsfHXV@redhat.com>
References: <20261210225456.142668-1-mwilck@suse.com>
 <20261210225456.142668-5-mwilck@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261210225456.142668-5-mwilck@suse.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: rYg6FA1zKExKUvZhgHSOPmqst1paryhvBWlDei3Nphs_1797049823
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 10, 2026 at 11:54:54PM +0100, Martin Wilck wrote:
> The test cases added in the previous commit started from a WWID as obtained
> from udev by multipathd. While that's instructive, it doesn't provide
> insight how actual device WWIDs would be transformed by the external tool
> (sg_inq or scsi_id) mangling the device WWID, and multipathd later
> unmangling it. It is important to verify that multipathd's unmangling
> algorithm handles the mangled (or not mangled) input from different
> external tools as well as possible. As noted in the previous commit
> description, multipathd must avoid using WWIDs with '\xHH' character
> sequences internally, because they would be modified in a libdevmapper
> mangling/unmangling "round-trip".
> 
> Add another set of tests to fill this gap, focusing on possible
> "pathological" WWIDs, some of which wouldn't have been handled gracefully
> before the addition of the unmangling code. Most of these "pathological"
> WWIDs contain '\xHH' character sequences. This condition is unlikely to
> occur in practice, but multipathd should handle it correctly nonetheless.
> 
> Start from a device WWID, mangle it like sg_inq (for SCSI name strings
> before and after sg3_utils commit 2fe1452, and for T10 vendor IDs) and
> scsi_id do, and verify the result of maybe_unmangle_wwid(). Check that
> libdm accepts the result and doesn't change it.
> 
> Some of these tests would fail with the current code. These tests are
> skipped for those external tools for which they fail.
> 
> Note: These tests can also be read as an illustration what happens to
> certain kinds of strings in the mangling/unmangling procedure.
> (struct mangle_test)->orig is the device WWID. It is also the WWID that
> would be obtained by multipathd 0.15.1 and earlier with sg_inq before
> commit 2fe1452. The struct mangle_result array shows the result of the
> external mangling and the subsequent unmangling for the different external
> tools. If the 2nd element for NO_MANGLE differs from "orig", the obtained
> WWID will change when multipathd is updated with the "old" sg_inq. If the
> 2nd element for SG_INQ_MANGLE differs, the WWID changes when updating both
> sg_inq and multipathd. For scsi_id, the WWID obtained by multipathd 0.15.1
> and earlier is the 1st array element, and the WWID obtained with the
> current code is the 2nd element.
> 
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Martin Wilck <mwilck@suse.com>
Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>

