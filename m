Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636982;
	b=meDUDX8YPTt9BswRr4FQJ54H/7/5mY62MjONXqYNpzlRPviYu3qPYRceFE1lFertmVOJ
	 ggnl/acTu7sgEpUY/nEzbn8Fnfm7edDMnQjOjTjZb/+Y641b1NSHEbkxapC9KNQbOQ3B4
	 Ygm0HKWfEFAMZz9xGkk69L9+lCfvFwkS2VqDRDo6wmU2+3v1AiXFHudUbcEMLHsbDlmLk
	 bwev8ao97eCBpPyNClaRWHw0tgW8WJWyjfCgYm03v5tQlL2nX+5z5ANU5VxZlqZXQfqHt
	 CXNUdSDEDOF4yZiB8v2T8CDrqumsfhwUV5Is5y2K41ARtOwhnhjNK+rX09CEm2xlinA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636982;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=iSHNHWZdQqTTnI3MOD9NtswFAktlGEMZbnpTdUxz7NM=;
	b=IuOkGEQLMzsQrMYhJ87flp01jIXFFD/OIyp8uWcBpECqfr8n5NTYZ+XW1OrPLtDJMPwO
	 ggVWULySKmPNXqkINQJCnU9FgsOv7aLdrvel97MorYo0Kveg87WdEx1Og+kt/3Dehvh1y
	 YKrFzA8uNBhym/ENcJ3EZYKu6JsqxUz5mtiNntfdABmFnWARzXs66/E642Vl/Cr1QfItU
	 UGd3lTKS5tPSBK+7wXXGFWVQHP2zZQNykojzxe403/Z5QsMjdSf5ADVS4pVmHh+Kol4AN
	 nYX/pIIr/nFZH5o6atkrs03EVV4P4gwyQatVpZs7WVk0qqKu/tIU1hXz6Ay0bXwwQkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z7JTgffS;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A6D606A32D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 23:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A6D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z7JTgffS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797636980;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iSHNHWZdQqTTnI3MOD9NtswFAktlGEMZbnpTdUxz7NM=;
	b=Z7JTgffSDc/viaoeHTdsOpO6+RHdVOuzKjaN7BTkRAAth/sEw5rpJPi2LaBYnEJidO/q34
	8m23Qd87WYvWhbG6PhtsW+zCJYM22acBzwwG24p3rB1Tly5w3d5P1bRZKuB+JaTeAZS7YM
	B8GYjyLeLMt1Qj6sudC7szPAUZfYBRQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-423-Mf0-sYncNBmTAyNcHWcTLQ-1; Fri,
 18 Dec 2026 23:36:16 +0000
X-MC-Unique: Mf0-sYncNBmTAyNcHWcTLQ-1
X-Mimecast-MFC-AGG-ID: Mf0-sYncNBmTAyNcHWcTLQ_1797636975
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 12638195609D;
	Fri, 18 Dec 2026 23:36:15 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A49AA3001449;
	Fri, 18 Dec 2026 23:36:14 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BINaDLI4065953
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 18:36:13 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BINaCh04065952;
	Fri, 18 Dec 2026 18:36:12 -0500
Date: Fri, 18 Dec 2026 18:36:12 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Ganesh Andhale <gandhale@redhat.com>
Cc: christophe.varoqui@opensvc.com, dm-devel@lists.linux.dev, mwilck@suse.com
Subject: Re: [PATCH v3 3/3] multipathd: add an interactive show version
 command
Message-ID: <ayXDbMjWgXGn0r1D@redhat.com>
References: <20261216123437.19289-1-gandhale@redhat.com>
 <20261216123437.19289-4-gandhale@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261216123437.19289-4-gandhale@redhat.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Ti2fgMSndaqwkLmOkT2cDdfmvEE4HLMrrIF6zBctZkA_1797636975
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 06:04:37PM +0530, Ganesh Andhale wrote:
> Collect the multipath-tools, libdevmapper, kernel device-mapper, and
> dm-multipath target versions in one reply for troubleshooting. Reuse
> libmp_get_version() and print unknown for any unavailable component.
> 
> Register the command without the map state lock. Both show version and
> list version are available to non-root users. Document the command and
> test both spellings and their supported abbreviations.
> 
> Suggested-by: Martin Wilck <mwilck@suse.com>
> Signed-off-by: Ganesh Andhale <gandhale@redhat.com>

Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>

