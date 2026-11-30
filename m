Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054213;
	b=jZo0McKm9QB38ml3PaA52aWkiSy6D7ADFlF7LCdImXFG9cPFdmKyTi2EBaUAuSVgNu6o
	 quMUFWANfKZHzbMC45S/EBRDxg7UIk3zfMGq6BZxjOd+1SAEKxmaUAAWNUn21gsFGKEgu
	 l780kwYN4sUcFcHxePuPOK43HHzTFPWl11MAk7mkMoalWjaP1CMTy0FvpWFmGIObBmpHN
	 tsStpSXrtU9HmBifuNbX4NlhDWz1cnbxrXCbCY+Krb7KQhI0KK5XYipVf2a3Rk9sGeEL9
	 ZnHMxEbEClUuRbMvD/G9QcY2h7FLsZMKCuUIa1bL4S4d819xnYyWDw+MxM7rJ3An54Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054213;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=2j4IjLhDebCXC6RTGWi7R6eUwO3b09kUf2dUndaWF+U=;
	b=Bb5CDSOdOg1t7L2DeHR8rd0D7Y43p4KfiyApP3xl3DaMKOKpUhgDrqhgCK8ZOjc3g8BL
	 nvjHHoFHVGN7+/JjFXwky6eTOtrnJzAIh83nV411J6BAjgHsXv7SX4KNDiaWNSSbf9PY2
	 5vO2tK+t3+hP3feSmVEpW3aVHbPcHyTkWDYklhEKKSWBhkScrQGfdFpwA9eOEBEZUvxff
	 3dxTmdZr0BUAZfcf9AVdCm2koRup6jBuSzcVpRcyM5pcBiSmCBOsC+To0q7Sny1V73mwa
	 kmpOn6dlOIblnmwHwQDGI2XamroN0+iYYObVHzUSXgkKCllLjSVNl1MoySz/G4ObN8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Em1xSTJQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73043606A33A
	for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 15:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73043606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Em1xSTJQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796054211;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2j4IjLhDebCXC6RTGWi7R6eUwO3b09kUf2dUndaWF+U=;
	b=Em1xSTJQY4ZmmpGOURCl34+EtEfmV65p/X1v3+E8cM38Bk0tWfnDTNk2pBKGTd+asTATKq
	iM/v681h8TbfrNIIv9G06N6wbiN7ht//JqFiSjW09PxpQG2XVCmF9zl2BN1ecOmqYvPhG6
	Ek6GqTsa3Q/UT2cbvOJaMMqVWxA4XkI=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-499-yVyHxmXrMfi4vUqIK0T_Lg-1; Mon,
 30 Nov 2026 15:56:49 +0000
X-MC-Unique: yVyHxmXrMfi4vUqIK0T_Lg-1
X-Mimecast-MFC-AGG-ID: yVyHxmXrMfi4vUqIK0T_Lg_1796054208
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CF07218021C3;
	Mon, 30 Nov 2026 15:56:47 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 765FA18011E3;
	Mon, 30 Nov 2026 15:56:47 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6AUFukNt3455294
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 10:56:46 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6AUFuk723455293;
	Mon, 30 Nov 2026 10:56:46 -0500
Date: Mon, 30 Nov 2026 10:56:46 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Xose Vazquez Perez <xose.vazquez@gmail.com>
Cc: Martin Wilck <mwilck@suse.com>,
        Christophe Varoqui <christophe.varoqui@opensvc.com>,
        DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: Re: [PATCH 0/7] multipath-tools: hwtable updates/additions and
 version output in multipathc
Message-ID: <aw2cvlPcDadp9vue@redhat.com>
References: <20261125102605.82009-1-xose.vazquez@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261125102605.82009-1-xose.vazquez@gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: cmSqUPAGsf60uDEP_8OJXgMrPBV2NjVNtCpavSvWDLc_1796054208
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Nov 25, 2026 at 11:25:57AM +0100, Xose Vazquez Perez wrote:
> Xose Vazquez Perez (7):
>   multipath-tools: hwtable: reformat EMC/Celerra entry
>   multipath-tools: hwtable: clarify FlashSystem(RamSan) NVMe comment
>   multipath-tools: hwtable: use exact FlashSystem (RamSan) NVMe product ID
>   multipath-tools: hwtable: add StorONE/S1
>   multipath-tools: multipathc: print version string on startup
>   multipath-tools: hwtable: add Zadara VPSA
>   multipath-tools: multipathd.8.in: restore the original layout
> 
>  libmultipath/hwtable.c     | 30 +++++++++++++++++++++++++++---
>  multipathd/multipathc.c    |  3 +++
>  multipathd/multipathd.8.in |  2 +-
>  3 files changed, 31 insertions(+), 4 deletions(-)
for everything except patch 5:
Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>

