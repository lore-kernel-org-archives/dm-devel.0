Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633210;
	b=d40KmYiN7+iq9ub3JZzou5bd+NyqvBGXIEHX8ITHJuejQao1M/dKpUo4mEPNuSLl/nOZ
	 /GbAez44W9kgaxmkbS5nnZIWBVc8K95MfwT38h5ic4xXzRm8lp6ZVa4IijfLMAXC46V7x
	 9ZWGs1P9oMYb0f37atm6QnkQx6hBJhjKXikvKQ4hnMuweVoa8+l355AmtuT8aqgLAWoL/
	 qjejQ1kriaNh6QxFQD6zsh/0G1Y05sZG9U98mLeDSOvr1OpQ7+koO/Peyz24YdbnI6PUT
	 U2a8kZCvQzeac8IEJQJTQmXh+VlFd3lFRjXGt57MGSzmAGmCVfdU8PP9r5DixP+22NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633210;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=64SesN7juc1Oo2WQBHt1PKRWpYR/8fmp2AyFGgybPwU=;
	b=CwsENDRG/lvtzRAC0iUS8WVYyV8yyhjyxxuz1nHyOCDi0l5isy0mZthFWBRcGmQdvwVR
	 BniBSfmRVwwUdI06zTPNLro4YwmdZ80a36TLpbwoRPJY5kmddh1tCDwqFBmDcCdrhY4tT
	 8hyYe197z+8b/Q0yTNRqKmdNjW7kJTg37kX36SQ3jNKrBfYak2c9U/MgBXA+b9xyhwk/j
	 lYHtbfDI5I6RwYeY8oxSxYMaYmTat931e1en1GRr5DZhWE0IEHH0kUkyLthOjPHveS3Qa
	 W8EnMXkR27bFAe+bapXF69HCriCkfdt1+wMveSW7PgXQzJ//El+xepBRPgGE+9u1muw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="eKo3hYM/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23173606A32D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 22:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23173606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eKo3hYM/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797633209;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=64SesN7juc1Oo2WQBHt1PKRWpYR/8fmp2AyFGgybPwU=;
	b=eKo3hYM/y9dpt7xgJQ+87XM1rvTPt8+IuUQ7xLkgSMHHOFfgAVL/CnYl6d2avEKvKP5ejW
	bANIWeB3It8f+3FljlqbbaC6gaycxHnzWOaTdKnOA6SBZLGfZDi5KgE2QqI/kgoXBQDiG+
	UNgxkqzTqhFRtpecghRQV2rOZaTbYgM=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-372--nfoAMkyOlme_D60Pr3M7Q-1; Fri,
 18 Dec 2026 22:33:23 +0000
X-MC-Unique: -nfoAMkyOlme_D60Pr3M7Q-1
X-Mimecast-MFC-AGG-ID: -nfoAMkyOlme_D60Pr3M7Q_1797633202
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DF2E919560A2;
	Fri, 18 Dec 2026 22:33:21 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7DF9F180047A;
	Fri, 18 Dec 2026 22:33:21 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BIMXK964002462
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 17:33:20 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BIMXJVn4002461;
	Fri, 18 Dec 2026 17:33:19 -0500
Date: Fri, 18 Dec 2026 17:33:19 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Ganesh Andhale <gandhale@redhat.com>
Cc: christophe.varoqui@opensvc.com, dm-devel@lists.linux.dev, mwilck@suse.com
Subject: Re: [PATCH v3 2/3] multipathd: add an interactive help command
Message-ID: <ayW0r-R-V4U1lbI_@redhat.com>
References: <20261216123437.19289-1-gandhale@redhat.com>
 <20261216123437.19289-3-gandhale@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261216123437.19289-3-gandhale@redhat.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: NGYxVb6aq-hXyB0QCKtGvHohEn24psPxuBv5Yi7uZDg_1797633202
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 06:04:36PM +0530, Ganesh Andhale wrote:
> Add help so users can list supported commands directly.
> Reuse the generated command reference to keep the output in sync with the
> registered commands. Allow non-root users to run help without taking the
> map state lock.
> 
> Document help and test that the parser accepts help and rejects ?.
> 
> Suggested-by: Martin Wilck <mwilck@suse.com>
> Signed-off-by: Ganesh Andhale <gandhale@redhat.com>
> Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>
> ---

In general, when you resubmit a patch with changes, you should remove
any Reviewed-by trailers. But this still looks fine to me. I personally
wouldn't have added a test for not accepting "?", but we don't have a
test that checks non-alphabetic characters, so it seems reasonable.

Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>

